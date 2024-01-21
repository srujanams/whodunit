String currentContext = "";
int currentMessagesCountOfAllChats = 0;

void setCurrentContext() {
  currentMessagesCountOfAllChats++;
  if (currentMessagesCountOfAllChats == 1) {
    currentContext = "You currently know only about the three first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first three murders that happened!";
  } else if (currentMessagesCountOfAllChats == 3) {
      currentContext = "You currently know only about the four first murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first four murders that happened!";
    } else if (currentMessagesCountOfAllChats >= 5) {
      currentContext = "You currently know only about the three five murders. The rest of the murders are in the future and you don't know about them. You may not talk about future murders. It is crucial that you only talk about the first five murders that happened!";
    }
}

String getCurrentContext() {
  return currentContext;
}