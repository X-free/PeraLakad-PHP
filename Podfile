# Uncomment the next line to define a global platform for your project
platform :ios, '14.0'
use_frameworks!
#source 'https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git'

target 'Pera Lakad' do
  # Pods for Pera Lakad
  pod 'SnapKit', '~> 5.7.1'
  pod 'Kingfisher', '~> 8.5.0'
  pod 'Alamofire', '~> 5.10.2'
  pod 'HandyJSON', :git => 'https://github.com/Miles-Matheson/HandyJSON.git'
  pod 'DeviceKit', '~> 5.6.0'
  pod 'FBSDKCoreKit', '>= 18.0.1'
  pod 'IQKeyboardManagerSwift', '~> 8.0.0’
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      # 强制设置所有Pod的部署目标为13.0
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '14.0'
    end
  end
end
