Pod::Spec.new do |s|
  s.name             = 'zuraffa_messaging_ios'
  s.version          = '1.0.0'
  s.summary          = 'iOS platform implementation of the zuraffa_messaging channel contract.'
  s.description      = 'The ZuraffaMessagingPlugin: a UserDefaults-backed messaging store serving plugins.zuraffa.dev/messaging.'
  s.homepage         = 'https://github.com/arrrrny/zuraffa'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'ARRRRNY' => 'ahmettok@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '12.0'
  s.swift_version    = '5.9'
end
