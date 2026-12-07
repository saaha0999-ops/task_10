require 'xcodeproj'
project = Xcodeproj::Project.open('Runner.xcodeproj')
target = project.targets.find { |item| item.name == 'Runner' }
%w[Dev Prod].each do |flavor|
%w[Debug Release Profile].each do |kind|
base = project.build_configurations.find { |config| config.name == kind }
next if base.nil?
name = "#{kind}-#{flavor}"
next if project.build_configurations.any? { |config| config.name == name }
project.add_build_configuration(name, kind == 'Debug' ? :debug : :release)
target.add_build_configuration(name, kind == 'Debug' ? :debug : :release)
target.build_configurations.find { |config| config.name == name }.build_settings.merge!(base.build_settings)
end
scheme = Xcodeproj::XCScheme.new
scheme.add_build_target(target)
scheme.set_launch_target(target)
scheme.launch_action.build_configuration = "Debug-#{flavor}"
scheme.test_action.build_configuration = "Debug-#{flavor}"
scheme.profile_action.build_configuration = "Profile-#{flavor}"
scheme.analyze_action.build_configuration = "Debug-#{flavor}"
scheme.archive_action.build_configuration = "Release-#{flavor}"
scheme.save_as(project.path, "Runner#{flavor}", true)
puts "Создана схема Runner#{flavor}"
end
project.save
