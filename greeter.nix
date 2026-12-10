{config, pkgs, ...}:

{

	services.greetd = {
	    enable = true;
	    settings = {
	        default_session = {
	            command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --width 150 --background matrix --greeting 'Enter the Matrix' --cmd start-hyprland";
		    user = "greeter";
		};
		
	    };
	};
}
