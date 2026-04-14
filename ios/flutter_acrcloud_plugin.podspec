#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_acrcloud.podspec' to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_acrcloud_plugin'
  s.version          = '0.0.1'
  s.summary          = 'A Flutter plugin for the ACRCloud music recognition API'
  s.description      = <<-DESC
A Flutter plugin for the ACRCloud music recognition API
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.public_header_files = 'Classes/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'
  s.vendored_frameworks = 'Libs/ACRCloudiOSSDK.xcframework'
  s.frameworks = 'AudioToolbox', 'AVFoundation', 'Security'
  s.library = 'stdc++'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'ENABLE_BITCODE' => 'NO' }
  s.swift_version = '5.0'
end
