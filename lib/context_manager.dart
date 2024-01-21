import 'package:whodunit/currentDeath_popup.dart';


String currentContext = "";
int currentMessagesCountOfAllChats = 0;

String currentDeath_popUp = "";

void setCurrentContext() {
  currentMessagesCountOfAllChats++;
  if (currentMessagesCountOfAllChats >= 1 && currentMessagesCountOfAllChats < 3) {
    currentContext = "You currently know only about the three first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first three murders that happened!";
    /*if (currentMessagesCountOfAllChats == 1) {
      currentDeath_popUp = "Anthony Marston died.";
    }*/
  } else if (currentMessagesCountOfAllChats >= 3 && currentMessagesCountOfAllChats < 5) {
      currentContext = "You currently know only about the four first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first four murders that happened!";
      if (currentMessagesCountOfAllChats == 3) {
        currentDeath_popUp = "Thomas Rogers died.";
      }
    } else if (currentMessagesCountOfAllChats >= 5 && currentMessagesCountOfAllChats < 7) {
        currentContext = "You currently know only about the five first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first five murders that happened!";
        if (currentMessagesCountOfAllChats == 5) {
          currentDeath_popUp = "Emily Brent died.";
        }
    } else if (currentMessagesCountOfAllChats >= 7 && currentMessagesCountOfAllChats < 9) {
        currentContext = "You currently know only about the six first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first six murders that happened!";
        if (currentMessagesCountOfAllChats == 7) {
          currentDeath_popUp = "Justice Wargrave died.";
        }
    } else if (currentMessagesCountOfAllChats >= 9 && currentMessagesCountOfAllChats < 11) {
        currentContext = "You currently know only about the seven first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first seven murders that happened!";
        if (currentMessagesCountOfAllChats == 9) {
          currentDeath_popUp = "Edward Armstrong died.";
        }
    } else if (currentMessagesCountOfAllChats >= 11 && currentMessagesCountOfAllChats < 13) {
        currentContext = "You currently know only about the eight first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first eight murders that happened!";
        if (currentMessagesCountOfAllChats == 11) {
          currentDeath_popUp = "William Blore died.";
        }
    } else if (currentMessagesCountOfAllChats >= 13 && currentMessagesCountOfAllChats < 15) {
        currentContext = "You currently know only about the nine first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first nine murders that happened!";
        if (currentMessagesCountOfAllChats == 13) {
          currentDeath_popUp = "Philip Lombard died.";
        }
    } else if (currentMessagesCountOfAllChats >= 15) {
        currentContext = "You now know about all ten murders that happened on the island.";
        if (currentMessagesCountOfAllChats == 15) {
          currentDeath_popUp = "Vera Claythorne died.";
        }
    }


}

String getCurrentContext() {
  return currentContext;
}
