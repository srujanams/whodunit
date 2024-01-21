import 'package:flutter/material.dart';
import 'animated_story_paragraph.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:core';

List<AnimatedStoryParagraph> animatedParagraphs({
  VoidCallback? onTap}) =>
    <AnimatedStoryParagraph>[
      AnimatedStoryParagraph(
        id: 0,
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              "On the desolate shores of Soldier Island, "
                  "a chilling tale of deception and murder unfolds. As the first "
                  "shadows of dusk fell upon the Island, an eclectic group of "
                  "strangers found themselves drawn together by a mysterious "
                  "invitation. Each invitee, carrying their own secrets and "
                  "burdens, arrived on the island's shores under the impression "
                  "of an idyllic escape. The imposing mansion, standing silent "
                  "against the tumultuous sea, awaited its temporary inhabitants."
                  "\n\n"
                  "However, the orchestrator of this peculiar gathering remained "
                  "shrouded in mystery.",
              textStyle: const TextStyle(
                fontSize: 20.0,
                color: Colors.white,
                fontFamily: 'New Century Schoolbook',
              ),
              textAlign: TextAlign.justify,
            ),
          ],
          onTap: onTap,
          pause: const Duration(milliseconds: 1000),
          displayFullTextOnTap: true,
          stopPauseOnTap: true,
          isRepeatingAnimation: false,
        ),
      ),
      AnimatedStoryParagraph(
        id: 1,
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              "The elusive Mr. Owen, the purported host,"
                  " was absent from the scene, leaving only his enigmatic presence "
                  "behind. The guests soon discovered that their absent host had "
                  "left behind a recorded message, accusing each of them of heinous "
                  "crimes that had escaped the hands of justice."
                  "\n\n"
                  "Isolation settled over Soldier Island like an impenetrable fog. "
                  "Boats that brought the guests now lay unmanned, rendering escape "
                  "impossible. The realization struck - they were trapped, with an "
                  "unseen adversary orchestrating a deadly game."
                  "\n\n"
                  "Three lives have been extinguished, leaving an ominous aura hanging "
                  "over the island.",
              textStyle: const TextStyle(
                fontSize: 20.0,
                color: Colors.white,
                fontFamily: 'New Century Schoolbook',
              ),
              textAlign: TextAlign.justify,
            ),
          ],
          onTap: onTap,
          pause: const Duration(milliseconds: 1000),
          displayFullTextOnTap: true,
          stopPauseOnTap: true,
          isRepeatingAnimation: false,
        ),
      ),
      AnimatedStoryParagraph(
        id: 2,
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              "Anthony Marston choked to his death, Mrs. Rogers "
                  "found dead in her sleep, and General Macarthur killed by a heavy "
                  "blow to his head. An ominous aura hangs over the island. As the "
                  "storm raged outside, a different storm brewed within the mansion's "
                  "walls—the storm of paranoia, suspicion, and a chilling uncertainty "
                  "about who among them was the true puppet master pulling the strings."
                  "\n\n"
                  "And so, the ominous tale of 'Whodunit' began, with the characters "
                  "gripped by the cruel hand of fate and the haunting presence of Mr. Owen. "
                  "The detective, you, now stands at the threshold of this enigmatic journey, "
                  "tasked with unraveling the secrets that bind these fates together.",
              textStyle: const TextStyle(
                fontSize: 20.0,
                color: Colors.white,
                fontFamily: 'New Century Schoolbook',
              ),
              textAlign: TextAlign.justify,
            ),
          ],
          onTap: onTap,
          pause: const Duration(milliseconds: 1000),
          displayFullTextOnTap: true,
          stopPauseOnTap: true,
          isRepeatingAnimation: false,
        ),
      ),
    ];
