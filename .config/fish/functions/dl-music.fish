function dl-music -d 'dowload music from youtube'
	yt-dlp -x --audio-format mp3 "$argv[1]"
end
