Pod::Spec.new do |s|

  s.name         = "SwiftyChain"
  s.version      = "0.10.3"
  s.summary      = "Swift Macro for creating chianing method."

  s.description  = <<-DESC
    Swift Macro for creating chianing method.
                   DESC

  s.homepage     = "https://github.com/sugc/SwiftyChain"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "sugc" => "https://github.com/sugc" }

  s.ios.deployment_target = "13.0"
  s.tvos.deployment_target = "13.0"
  s.osx.deployment_target = "10.15"
  s.watchos.deployment_target = "6.0"

  s.source       = { :git => "https://github.com/sugc/SwiftyChain.git", :tag => "#{s.version}" }

  s.prepare_command = 'swift build -c release && cp -f .build/release/SwiftyChainMacros-tool ./Binary/SwiftyChainMacros'

  s.source_files  = "Sources/SwiftyChain/**/*.{c,h,m,swift}"
  s.swift_versions = "5.9"

  # CocoaPods do not support Linux

  s.preserve_paths = ["Binary/SwiftyChainMacros"]
  s.pod_target_xcconfig = {
    'OTHER_SWIFT_FLAGS' => [
      '-load-plugin-executable ${PODS_ROOT}/SwiftyChain/Binary/SwiftyChainMacros#SwiftyChainMacros'
    ]
  }
  s.user_target_xcconfig = {
    'OTHER_SWIFT_FLAGS' => [
      '-load-plugin-executable ${PODS_ROOT}/SwiftyChain/Binary/SwiftyChainMacros#SwiftyChainMacros'
    ]
  }

end
