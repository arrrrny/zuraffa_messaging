Pod::Spec.new do |s|
  s.name             = 'zuraffa_messaging_macos'
  s.version          = '1.0.0'
  s.summary          = 'macOS platform implementation of the zuraffa_messaging channel contract.'
  s.description      = 'The ZuraffaMessagingPlugin: a UserDefaults-backed messaging store serving plugins.zuraffa.dev/messaging.'
  s.homepage         = 'https://github.com/arrrrny/zuraffa'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'ARRRRNY' => 'ahmettok@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'FlutterMacOS'
  s.platform         = :osx, '10.14'
  s.swift_version    = '5.9'
end
