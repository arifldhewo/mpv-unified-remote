local win = libs.win;
local keyboard = libs.keyboard;
local timer = libs.timer;
local server = libs.server;

local tid = -1;
local title = "";

events.detect = function ()
	return
		libs.fs.exists("C:\\Program Files\\mpv") or
		libs.fs.exists("C:\\Program Files (x86)\\mpv") or
		libs.fs.exists("C:\\mpv");
end

events.focus = function ()
	tid = timer.interval(actions.update, 500);
end

events.blur = function ()
	timer.cancel(tid);
end

--@help Update status information
actions.update = function ()
	local hwnd = win.find("mpv", nil);
	local _title = win.title(hwnd);
	if (_title == "") then
		_title = "[Not Playing]";
	end
	if (_title ~= title) then
		title = _title;
		server.update({ id = "info", text = title });
	end
end

--@help Focus mpv application
actions.switch = function ()
	if OS_WINDOWS then
		local hwnd = win.window("mpv.exe");
		if (hwnd == 0) then actions.launch(); end
		win.switchtowait("mpv.exe");
	end
end

--@help Launch mpv application
actions.launch = function ()
	if OS_WINDOWS then
		pcall(function ()
			os.start("mpv.exe");
		end);
	end
end

--@help Next file
actions.next = function ()
	actions.switch();
	keyboard.stroke("shift", "oem_period");
end

--@help Previous file
actions.previous = function ()
	actions.switch();
	keyboard.stroke("shift", "oem_comma");
end

--@help Seek forward
actions.seek_forward = function ()
	actions.switch();
	keyboard.stroke("right");
end

--@help Seek backward
actions.seek_backward = function ()
	actions.switch();
	keyboard.stroke("left");
end

--@help Seek forward 1 minute
actions.seek_forward_min = function ()
	actions.switch();
	keyboard.stroke("up");
end

--@help Seek backward 1 minute
actions.seek_backward_min = function ()
	actions.switch();
	keyboard.stroke("down");
end

--@help Raise volume
actions.volume_up = function ()
	actions.switch();
	keyboard.stroke("digit0");
end

--@help Lower volume
actions.volume_down = function ()
	actions.switch();
	keyboard.stroke("digit9");
end

--@help Mute volume
actions.volume_mute = function ()
	actions.switch();
	keyboard.stroke("m");
end

--@help Toggle playback state
actions.play_pause = function ()
	actions.switch();
	keyboard.stroke("space");
end

--@help Stop playback
actions.stop = function ()
	actions.switch();
	keyboard.stroke("q");
end

--@help Toggle fullscreen
actions.fullscreen = function ()
	actions.switch();
	keyboard.stroke("f");
end
