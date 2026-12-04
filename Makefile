MAIN = variaciones
OUT  = build
SRC  = $(MAIN).ly $(wildcard music/*.ly)

# Works on both computers: Windows (FluidSynth + SoundFont) and Linux (TiMidity).
# LilyPond names the MIDI .mid on Windows and .midi on Linux.
ifeq ($(OS),Windows_NT)
  MID = $(OUT)/$(MAIN).mid
else
  MID = $(OUT)/$(MAIN).midi
endif

# Silence at the start of the MP3, in milliseconds
SILENCE = 1500

# SoundFont used on Windows (override: make SF2=path/to/other.sf2)
SF2 ?= E:/fluidsynth/GeneralUser-GS.sf2

# `make` = PDF + MIDI + MP3, all in build/
all: $(OUT)/$(MAIN).pdf $(OUT)/$(MAIN).mp3

# One LilyPond run produces both the PDF and the MIDI
$(OUT)/$(MAIN).pdf $(MID) &: $(SRC)
	@mkdir -p $(OUT)
	lilypond -o $(OUT)/ $(MAIN).ly
	@cp $(OUT)/$(MAIN).pdf $(MAIN).pdf

ifeq ($(OS),Windows_NT)

# MIDI -> MP3 (FluidSynth renders a temporary .wav, FFmpeg encodes it)
$(OUT)/$(MAIN).mp3: $(MID) Makefile
	fluidsynth -ni -q -g 1.0 -r 44100 -F $(OUT)/$(MAIN).wav $(SF2) $<
	ffmpeg -y -loglevel error -i $(OUT)/$(MAIN).wav -af adelay=$(SILENCE):all=1 -q:a 2 $@
	@rm -f $(OUT)/$(MAIN).wav

play: $(MID)
	fluidsynth -i -q $(SF2) $<

else

# MIDI -> MP3 (TiMidity renders, FFmpeg encodes; no big .wav on disk)
$(OUT)/$(MAIN).mp3: $(MID) Makefile
	timidity -Ow -o - $< 2>/dev/null | ffmpeg -y -loglevel error -i - -af adelay=$(SILENCE):all=1 -q:a 2 $@

play: $(MID)
	timidity $<

endif

clean:
	rm -rf $(OUT)

.PHONY: all play clean
