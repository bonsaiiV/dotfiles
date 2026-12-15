function syncmusic
	rsync -ruav "pi:Music/" "$HOME/Music/" 
	rsync -ruav "$HOME/Music/" "pi:Music/"
end
