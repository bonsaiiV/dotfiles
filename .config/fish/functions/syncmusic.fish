function syncmusic
	rsync -ruav "pi:music/" "$HOME/music/" 
	rsync -ruav "$HOME/music/" "pi:music/"
end
