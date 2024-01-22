import 'package:whodunit/currentDeath_popup.dart';


String currentContext = "";
int currentMessagesCountOfAllChats = 0;

String currentDeath_popUp = "";

void setCurrentContext() {
  currentMessagesCountOfAllChats++;
  if (currentMessagesCountOfAllChats < 5) {
    currentContext = "You currently know only about the three first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first three murders that happened!";
  } else if (currentMessagesCountOfAllChats >= 5 && currentMessagesCountOfAllChats < 10) {
      currentContext = "You currently know only about the first four murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first four murders that happened!";
      if (currentMessagesCountOfAllChats == 5) {
        currentDeath_popUp = "Thomas Rogers died.";
      }
    } else if (currentMessagesCountOfAllChats >= 10 && currentMessagesCountOfAllChats < 15) {
        currentContext = "You currently know only about the first five murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first five murders that happened!";
        if (currentMessagesCountOfAllChats == 10) {
          currentDeath_popUp = "Emily Brent died.";
        }
    } else if (currentMessagesCountOfAllChats >= 15 && currentMessagesCountOfAllChats < 20) {
        currentContext = "You currently know only about the first six murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first six murders that happened!";
        if (currentMessagesCountOfAllChats == 15) {
          currentDeath_popUp = "Justice Wargrave died.";
        }
    } else if (currentMessagesCountOfAllChats >= 20 && currentMessagesCountOfAllChats < 25) {
        currentContext = "You currently know only about the first seven murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first seven murders that happened!";
        if (currentMessagesCountOfAllChats == 20) {
          currentDeath_popUp = "Edward Armstrong died.";
        }
    } else if (currentMessagesCountOfAllChats >= 25 && currentMessagesCountOfAllChats < 30) {
        currentContext = "You currently know only about the first eight murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first eight murders that happened!";
        if (currentMessagesCountOfAllChats == 25) {
          currentDeath_popUp = "William Blore died.";
        }
    } else if (currentMessagesCountOfAllChats >= 30 && currentMessagesCountOfAllChats < 35) {
        currentContext = "You currently know only about the first nine murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first nine murders that happened!";
        if (currentMessagesCountOfAllChats == 30) {
          currentDeath_popUp = "Philip Lombard died.";
        }
    } else if (currentMessagesCountOfAllChats >= 40) {
        currentContext = "You now know about all ten murders that happened on the island.";
        if (currentMessagesCountOfAllChats == 40) {
          currentDeath_popUp = "Vera Claythorne died.";
        }
    }


}

String getCurrentContext() {
  return currentContext;
}
