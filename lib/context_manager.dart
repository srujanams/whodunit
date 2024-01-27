import 'package:whodunit/currentDeath_popup.dart';
import 'package:whodunit/screens/living_room__home.dart';


String currentContext = "";
int currentMessagesCountOfAllChats = 0;

String currentDeath_popUp = "";

bool thomasDead = false;
bool emilyDead = false;
bool justiceDead = false;
bool edwardDead = false;
bool williamDead = false;
bool philipDead = false;
bool veraDead = false;

bool visibilityGuessButton = false;

void setCurrentContext(bool initialize) {
  if (initialize == false) {
    currentMessagesCountOfAllChats++;
  }

  // 3 murders
  if (currentMessagesCountOfAllChats < 5) {
    currentContext = "You currently know only about the three first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first three murders that happened!";
  }

  // 4 murders
  if (currentMessagesCountOfAllChats >= 5) {
    thomasDead = true;
    visibilityGuessButton = true;
    if (currentMessagesCountOfAllChats == 5) {
      currentDeath_popUp = "Thomas Rogers died.";
    }
    if(currentMessagesCountOfAllChats < 10) {
     currentContext = "You currently know only about the first four murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first four murders that happened!";
    }
  }

  // 5 murders
  if (currentMessagesCountOfAllChats >= 10) {
    emilyDead = true;
    if (currentMessagesCountOfAllChats == 10) {
      currentDeath_popUp = "Emily Brent died.";
    }
    if (currentMessagesCountOfAllChats < 15) {
      currentContext = "You currently know only about the first five murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first five murders that happened!";
    }
  }

  // 6 murders
  if (currentMessagesCountOfAllChats >= 15) {
    justiceDead = true;
    if (currentMessagesCountOfAllChats == 15) {
      currentDeath_popUp = "Justice Wargrave died.";
    }
    if (currentMessagesCountOfAllChats < 20) {
      currentContext = "You currently know only about the first six murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first six murders that happened!";
    }
  }

  // 7 murders
  if (currentMessagesCountOfAllChats >= 20) {
    edwardDead = true;
    if (currentMessagesCountOfAllChats == 20) {
      currentDeath_popUp = "Edward Armstrong died.";
    }
    if (currentMessagesCountOfAllChats < 25) {
      currentContext = "You currently know only about the first seven murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first seven murders that happened!";
    }
  }

  // 8 murders
  if (currentMessagesCountOfAllChats >= 25) {
    williamDead = true;
    if (currentMessagesCountOfAllChats == 25) {
      currentDeath_popUp = "William Blore died.";
    }
    if (currentMessagesCountOfAllChats < 30) {
      currentContext = "You currently know only about the first eight murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first eight murders that happened!";
    }
  }

  // 9 murders
  if (currentMessagesCountOfAllChats >= 30) {
    philipDead = true;
    if (currentMessagesCountOfAllChats == 30) {
      currentDeath_popUp = "Philip Lombard died.";
    }
    if (currentMessagesCountOfAllChats < 35) {
      currentContext = "You currently know only about the first nine murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first nine murders that happened!";
    }
  }

  // 10 murders
  if (currentMessagesCountOfAllChats >= 35) {
    veraDead = true;
    currentContext = "You now know about all ten murders that happened on the island.";
    if (currentMessagesCountOfAllChats == 35) {
      currentDeath_popUp = "Vera Claythorne died.";
    }
  }


}

String getCurrentContext() {
  return currentContext;
}
