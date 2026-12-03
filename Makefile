.PHONY: icons upgrade clean

default: upgrade

icons:
	@echo "Generating launcher icons..."
	@fvm dart run launcher_icons
	@rm -rf macos/AppIcon.icon
	@cp -r assets/icons/icon_macos.icon macos/AppIcon.icon
	@make clean

upgrade:
	@echo "Upgrading packages..."
	@make clean
	@fvm flutter pub upgrade
	@fvm flutter pub upgrade --major-versions

clean:
	@echo "Cleaning the project..."
	@fvm flutter clean
	@fvm flutter pub get
