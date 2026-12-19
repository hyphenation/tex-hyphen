#!/usr/bin/env ruby
#
# This script generates hyphenation patterns for Azerbaijani
#
# The patterns follow the scheme of generate_patterns_tr.rb (after
# Pierre A. MacKay's turk_hyf.c), adapted for the Azerbaijani alphabet
# and syllable rules.
#
# Script written in December 2026 by Ismat Samadov

# open file for writing the patterns
# $az = File.new("hyph-az.tex", "w")
# in TDS
$az = File.new("../../../../../tex/generic/hyph-utf8/patterns/tex/hyph-az.tex", "w")

# write comments into the file
def add_comment(str)
	$az.puts "% " + str.gsub(/\n/, "\n% ").gsub(/% \n/, "%\n")
end

# define a class of vowels and consonants
vowels = %w{a ı o u e ə i ö ü}
consonants = %w{b c ç d f g ğ h x j k q l m n p r s ş t v y z}

# start the file
$az.puts <<'HEADER'
% title: Hyphenation patterns for Azerbaijani
% copyright: Copyright (C) 2026 Ismat Samadov
% notice: This file is part of the hyph-utf8 package.
%     See http://www.hyphenation.org/tex for more information.
% language:
%     name: Azerbaijani
%     tag: az
% version: 0.1 20 December 2026
% authors:
%   -
%     name: Ismat Samadov
% licence:
%     name: MIT
%     url: https://opensource.org/licenses/MIT
%     text: >
%         Permission is hereby granted, free of charge, to any person obtaining a copy
%         of this software and associated documentation files (the "Software"), to deal
%         in the Software without restriction, including without limitation the rights
%         to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
%         copies of the Software, and to permit persons to whom the Software is
%         furnished to do so, subject to the following conditions:
%
%         The above copyright notice and this permission notice shall be included in
%         all copies or substantial portions of the Software.
%
%         THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
%         IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
%         FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL THE
%         AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
%         LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
%         OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
%         THE SOFTWARE.
% hyphenmins:
%     typesetting:
%         left: 2
%         right: 2
% texlive:
%     babelname: azerbaijani
%     message: Azerbaijani hyphenation patterns
%     description: |-
%         Hyphenation patterns for Azerbaijani for Unicode engines.
%         Auto-generated from a script included in hyph-utf8.
% ==========================================
HEADER

add_comment(
"This file is auto-generated from source/generic/hyph-utf8/languages/az/generate_patterns_az.rb
that is part of hyph-utf8.  Please don't modify this file; modify the generating script instead.

Azerbaijani words are hyphenated between syllables, and every syllable has
exactly one vowel.  A single consonant between two vowels starts the next
syllable (ki-tab, a-xır); of two or more consonants between vowels only the
last one does (mək-təb, türk-cə, dost-luq).  Two vowels next to each other
belong to different syllables (sa-at, mü-əl-lim, ai-lə).  A single letter is
not left at the end of a line or carried over to the next one, hence the
minima of 2.")

$az.puts '\patterns{'

add_comment("prohibit hyphen before vowels, allow after")
vowels.each do |vowel|
	$az.puts "2#{vowel}1"
end

add_comment("allow hyphen either side of consonants")
consonants.each do |cons|
	$az.puts "1#{cons}1"
end

add_comment("prohibit hyphen before pair of consonants\nmany pairs generated here are impossible anyway")
consonants.each do |c1|
	consonants.each do |c2|
		$az.puts "2#{c1}#{c2}"
	end
end

add_comment("allow hyphen between vowels\nseveral phonetically impossible pairs here")
vowels.each do |v1|
	vowels.each do |v2|
		$az.puts "#{v1}3#{v2}"
	end
end

add_comment("keep together the consonants that start a loanword (strategiya, knyaz)")
consonants.each do |c1|
	consonants.each do |c2|
		$az.puts ".#{c1}#{c2}2"
	end
end

# end the file
$az.puts '}'
$az.close
