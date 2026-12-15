function syncmusic
	rsync -rut "pi:music/" "$HOME/music" 
	rsync -rut "$HOME/music" "pi:music/"
end
