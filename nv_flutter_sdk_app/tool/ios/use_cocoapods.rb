require 'fileutils'
require 'xcodeproj'

app = File.expand_path('../..', __dir__)
project_path = File.join(app, 'ios', 'Runner.xcodeproj')
project = Xcodeproj::Project.open(project_path)
flutter_package_path = 'Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage'

packages = project.root_object.package_references.select do |reference|
  case reference.isa
  when 'XCLocalSwiftPackageReference'
    reference.relative_path == flutter_package_path
  when 'XCRemoteSwiftPackageReference'
    reference.repositoryURL.match?(%r{/tagnpin/nvecta-ios-sdk(?:\.git)?/?\z}i)
  end
end
products = %w[FlutterGeneratedPluginSwiftPackage notifyvisitorsNotificationService]
project.targets.each do |target|
  target.frameworks_build_phase.files.select do |file|
    products.include?(file.product_ref&.product_name)
  end.each(&:remove_from_project)

  target.package_product_dependencies.select do |dependency|
    products.include?(dependency.product_name)
  end.each(&:remove_from_project)
end
packages.each(&:remove_from_project)
project.files.select { |file| file.path == flutter_package_path }.each(&:remove_from_project)

scheme_path = File.join(project_path, 'xcshareddata', 'xcschemes', 'Runner.xcscheme')
scheme = Xcodeproj::XCScheme.new(scheme_path)
scheme.build_action.pre_actions = Array(scheme.build_action.pre_actions).reject do |action|
  action.action_content.title == 'Run Prepare Flutter Framework Script'
end

pubspec_path = File.join(app, 'pubspec.yaml')
pubspec = File.read(pubspec_path)
swiftpm_setting = /^([ \t]*enable-swift-package-manager:[ \t]*)(true|false)$/
abort 'Expected a single SwiftPM flag in the app pubspec.' unless pubspec.scan(swiftpm_setting).length == 1

project.save
scheme.save!
File.write(pubspec_path, pubspec.sub(swiftpm_setting, '\\1false'))
FileUtils.cp(File.join(__dir__, 'Podfile'), File.join(app, 'ios', 'Podfile'))
puts 'Configured the Runner and notification service extension for CocoaPods.'
