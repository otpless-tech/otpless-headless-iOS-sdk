# Public podspec for the BINARY OtplessBM release. Rendered by release/make-release.sh
# (the version, sha256 and repo name are filled in), then published to the public repo(s).
#
# The downloaded zip (OtplessBM-<version>.zip) contains:
#   OtplessBM.xcframework   prebuilt core (static, stripped, OtplessEventIO built in)
#   PrivacyInfo.xcprivacy   Apple privacy manifest (a static framework can't carry resources itself)
#   Addons/                 Facebook / Google add-on sources (compiled in the client's build)
#   LICENSE
Pod::Spec.new do |s|
  s.name             = 'OtplessBM'
  s.version          = '4.0.0'
  s.summary          = 'Standalone SDK for Otpless Headless functionality.'
  s.description      = <<-DESC
  'OtplessBM is a modern iOS SDK built with Swift that provides Otpless' Headless capabilities. Get your user authentication sorted in just five minutes by integrating of Otpless sdk.'
  DESC
  s.homepage         = 'https://github.com/otpless-tech/otpless-headless-iOS-sdk'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Otpless' => 'sparsh.chadha@otpless.com' }
  s.source           = {
    :http   => 'https://github.com/otpless-tech/otpless-headless-iOS-sdk/releases/download/4.0.0/OtplessBM-4.0.0.zip',
    :sha256 => '6767589d9c9ade8d3e13b2d1b171df73027532ad0357b847f7581de0ab630aec'
  }
  s.social_media_url = 'https://twitter.com/otpless'
  s.ios.deployment_target = '15.0'
  s.swift_versions   = ['5.5', '5.6', '5.7', '5.8', '5.9', '6.0']
  s.static_framework = true
  # Add-on sources compile into their own module so they don't clash with the binary OtplessBM module.
  # The core finds the add-ons by their Objective-C names, so this name is never visible to clients.
  s.module_name      = 'OtplessBMAddons'
  # No default_subspecs, as in production: a plain `pod 'OtplessBM'` installs all subspecs (Core + FB + Google).

  s.subspec 'Core' do |core|
    core.vendored_frameworks = 'OtplessBM.xcframework'
    core.resource_bundles    = { 'OtplessBM' => ['PrivacyInfo.xcprivacy'] }
  end

  s.subspec 'FacebookSupport' do |fb|
    fb.dependency 'OtplessBM/Core'
    fb.source_files = 'Addons/OtplessBMFacebook/**/*.swift'
    fb.dependency 'FBSDKCoreKit', '~> 17.0.2'
    fb.dependency 'FBSDKLoginKit', '~> 17.0.2'
  end

  s.subspec 'GoogleSupport' do |google|
    google.dependency 'OtplessBM/Core'
    google.source_files = 'Addons/OtplessBMGoogle/**/*.swift'
    google.dependency 'GoogleSignIn', '~> 9.0'
    google.dependency 'GoogleSignInSwiftSupport', '~> 9.0'
  end
end
