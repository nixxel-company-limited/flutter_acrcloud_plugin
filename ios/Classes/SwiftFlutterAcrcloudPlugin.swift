import Flutter
import UIKit

public class SwiftFlutterAcrcloudPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_acrcloud", binaryMessenger: registrar.messenger())
    let instance = SwiftFlutterAcrcloudPlugin(channel)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  var channel: FlutterMethodChannel!
  
  var _config: ACRCloudConfig!
  var _client: ACRCloudRecognition?

  var isListening = false

  /// Recognising takes about half a second. On the main thread it kept the app from noticing that the phone was locked.
  private let recognition = DispatchQueue(label: "flutter_acrcloud.recognition", qos: .userInitiated)

  init(_ channel: FlutterMethodChannel) {
    self.channel = channel
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments as? Dictionary<String, AnyObject>

    if call.method == "setUp" {
      self._config = ACRCloudConfig()

      _config.accessKey = (args!["accessKey"] as! String)
      _config.accessSecret = (args!["accessSecret"] as! String)
      _config.host = (args!["host"] as! String)

      _config.recMode = rec_mode_remote
      _config.requestTimeout = 10
      _config.protocol = "https"

      _config.resultBlock = {[weak self] res, resType in
        self?.handleResult(res!, resType:resType)
      }

      _config.volumeBlock = {[weak self] volume in
        self?.handleVolume(volume)
      }

      self._client = ACRCloudRecognition(config: _config)
      result(true)
    }

    else if call.method == "listen" {
      if self.isListening {
        result(nil)
        return
      }

      isListening = true
      self._client!.startRecordRec()
      result(true)
    }
        
    else if call.method == "cancel" {
        if !self.isListening {
            result(nil)
            return
        }
        
        self._client!.stopRecordRec()
        self.isListening = false
        result(true)
    } else if call.method == "createFingerprint" {
        guard let args = call.arguments as? [String: Any] else {
          result(FlutterError(code: "INVALID_ARGUMENT", message: "Missing or invalid PCM", details: nil))
          return
        }

        guard let flutterPcmData = args["pcmData"] as? FlutterStandardTypedData else {
            result(FlutterError(code: "INVALID_ARGUMENT", message: "Cannot Cast pcm", details: nil))
            return
        }

        let pcmData = Data(flutterPcmData.data)
        let sampleRate = UInt32(args["sampleRate"] as? Int ?? 8000)
        let channels = Int16(args["channels"] as? Int ?? 1)

        recognition.async {
            let fingerprintData = ACRCloudRecognition.get_fingerprint(pcmData, sampleRate: sampleRate, nChannel: channels)
            DispatchQueue.main.async {
                if let fingerprintData = fingerprintData {
                    result(fingerprintData)
                } else {
                    result(FlutterError(code: "FINGERPRINT_ERROR", message: "Failed to create fingerprint", details: nil))
                }
            }
        }
    } else if call.method == "recognizeFingerprint" {
         guard let args = call.arguments as? [String: Any],
              let flutterFingerprintData = args["fingerprint"] as? FlutterStandardTypedData else {
          result(FlutterError(code: "INVALID_ARGUMENT", message: "Missing or invalid fingerprint", details: nil))
          return
        }

        let fingerprintData = Data(flutterFingerprintData.data)
        let client = self._client!
        recognition.async {
            let recResult = client.recognize_fp(fingerprintData)
            DispatchQueue.main.async {
                result(recResult)
            }
        }
    }

    else {
      result(FlutterMethodNotImplemented)
    }
  }

  func handleResult(_ res: String, resType: ACRCloudResultType) -> Void {
    DispatchQueue.main.async {
      self._client?.stopRecordRec()
      self.isListening = false
      self.channel.invokeMethod("result", arguments: res)
    }
  }

  func handleVolume(_ volume: Float) -> Void {
    DispatchQueue.main.async {
      self.channel.invokeMethod("volume", arguments: volume)
    }
  }
}
