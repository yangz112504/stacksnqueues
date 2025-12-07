# BPM
use_bpm 64

# Instruments
mel_synth = :piano
kick_sample = :bd_haus
hihat_sample = :drum_cymbal_closed

# Note Function
define :n do |note, dur|
  use_synth mel_synth   # now uses your mel_synth variable
  play note, amp: 1.5
  sleep dur
end

# Intro Function
define :intro do
  3.times do
    n :C2, 0.5
    n [:C4, :E4], 0.5
    n :G1, 0.5
    n [:C4, :E4], 0.5
  end
  
  n [:C2, :C4, :E4], 1.5
end

# Chorus
define :chorus do
  
  # Line 1
  n :C4, 0.5
  n :C4, 0.25
  n :C4, 0.25
  n :C4, 0.5
  n :C4, 0.5
  n :D4, 0.5
  n :D4, 0.25
  n :E4, 0.25
  n :D4, 1
  
  # Line 2
  n :C4, 0.5
  n :C4, 0.5
  n :C5, 1        # octave higher C
  n :B4, 0.5
  n :A4, 0.25
  n :G4, 0.25
  n :G4, 1
  
  # Line 3
  n :A4, 0.5
  n :A4, 0.25
  n :A4, 0.25
  n :G4, 0.5
  n :F4, 0.5
  n :G4, 0.5
  n :G4, 0.25
  n :A4, 0.25
  n :C4, 1
  
  # Line 4
  n :D4, 0.5
  n :D4, 0.25
  n :D4, 0.25
  n :C4, 0.5
  n :D4, 0.5
  n :A4, 0.25
  n :E4, 0.25
  n :A4, 0.5
  n :G4, 1.5
  
end

# Lead Up to Chorus
define :lead_up do
  n :G2, 0.18
  n :A2, 0.30
  n :B2, 0.18
end


# Drum Loop
set :drums_on, false

live_loop :drums do
  sync :drums_start       # wait for cue
  8.times do
    if get(:drums_on)
      sample kick_sample, amp: 2
      sleep 1
      sample hihat_sample, amp: 0.8
      sleep 1
    end
  end
end

# Song Arrangement

#Intro
intro

# Chorus
set :drums_on, false
chorus

# Chorus + Drums
3.times do
  lead_up
  
  set :drums_on, true
  cue :drums_start
  chorus
  set :drums_on, false
end