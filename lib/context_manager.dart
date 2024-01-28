import 'package:whodunit/currentDeath_popup.dart';
import 'package:whodunit/screens/living_room__home.dart';

bool loading = true;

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

  currentDeath_popUp = "";

  // 3 murders
  if (currentMessagesCountOfAllChats < 5) {
    currentContext = "You currently know ONLY about the first three murders – Anthony Marston, Mrs. Ethel Rogers, and General Macarthur. First murder: Anthony Marston - his drink was laced with Potassium Cyanide. Second murder – Ethel Rogers - the wife of Mr Rogers. She passed away in her sleep and it must be something she drank. Third murder – General John Gordon Macarthur. Justice Wargrave was the last to arrive at lunch. Dr Armstrong was the one who found General Macarthur dead.";
  }

  // 4 murders
  if (currentMessagesCountOfAllChats >= 5) {
    thomasDead = true;
    visibilityGuessButton = true;
    if (currentMessagesCountOfAllChats == 5) {
      currentDeath_popUp = "Thomas Rogers died.";
    }
    if(currentMessagesCountOfAllChats < 10) {
      currentContext = "You refreshLivingRoomcurrently know ONLY about the first four murders – Anthony Marston, Mrs Ethel Rogers, General Macarthur and now Mr Thomas Rogers. Mr Rogers was hit by an axe on the back of his head. Philip Lombard was the first to suspect that Mr Rogers was missing. Everybody was asleep when this happened but Miss Emily Brent’s room was empty and she was wandering about the island alone.’";
    }
  }

  // 5 murders
  if (currentMessagesCountOfAllChats >= 10) {
    emilyDead = true;
    if (currentMessagesCountOfAllChats == 10) {
      currentDeath_popUp = "Emily Brent died.";
    }
    if (currentMessagesCountOfAllChats < 15) {
      currentContext = "You currently know ONLY about the first five murders – Anthony Marston, Mrs Ethel Rogers, General Macarthur, Mr Thomas Rogers, and now Emily Brent. According to Dr Armstrong, she was injected with cyanide at breakfast. Mr Justice Wargrave offered Miss Brent some coffee during breakfast. Dr Armstrong mentions that he travels with the syringe as he is a doctor but the syringe is now missing. Mr Lombard’s revolver is also missing.";
    }
  }

  // 6 murders
  if (currentMessagesCountOfAllChats >= 15) {
    justiceDead = true;
    if (currentMessagesCountOfAllChats == 15) {
      currentDeath_popUp = "Justice Wargrave died.";
    }
    if (currentMessagesCountOfAllChats < 20) {
      currentContext = "You currently know ONLY about the first six murders – Anthony Marston, Mrs Ethel Rogers, General Macarthur, Mr Thomas Rogers, Emily Brent, and now Justice Wargrave. Wargrave was shot in the head. Mention how Dr Armstrong was the only one who examined Justice Wargrave. Lombard’s revolver is still missing.";
    }
  }

  // 7 murders
  if (currentMessagesCountOfAllChats >= 20) {
    edwardDead = true;
    if (currentMessagesCountOfAllChats == 20) {
      currentDeath_popUp = "Edward Armstrong died.";
    }
    if (currentMessagesCountOfAllChats < 25) {
      currentContext = "You currently know ONLY about the first six deaths – Anthony Marston, Mrs Ethel Rogers, General Macarthur, Mr Thomas Rogers, Emily Brent, and Justice Wargrave. And one missing person – Dr. Edward Armstrong. William Blore was the one who heard footsteps and saw a shadow go out the mansion. Philip Lombard believes Dr Armstrong to be the murderer. Vera Claythorne believes that it could be someone else and keeps referring to the ‘red herring’ from the poem. Blore suspects Philip Lombard.";
    }
  }

  // 8 murders
  if (currentMessagesCountOfAllChats >= 25) {
    williamDead = true;
    if (currentMessagesCountOfAllChats == 25) {
      currentDeath_popUp = "William Blore died.";
    }
    if (currentMessagesCountOfAllChats < 30) {
      currentContext = "You currently know ONLY about the first seven murders – Anthony Marston, Mrs. Rogers, General Macarthur, Emily Brent, Mr. Rogers, Justice Wargrave and William Blore, and one person is missing – Dr. Armstrong. William Blore was crushed to death by a marble bear-shaped clock statue. Philip Lombard and Vera Claythorne, both think that Dr Armstrong is the killer until they find his dead body washed up on the shore.";
    }
  }

  // 9 murders
  if (currentMessagesCountOfAllChats >= 30) {
    philipDead = true;
    if (currentMessagesCountOfAllChats == 30) {
      currentDeath_popUp = "Philip Lombard died.";
    }
    if (currentMessagesCountOfAllChats < 35) {
      currentContext = "You currently know ONLY about the first nine murders– Anthony Marston, Mrs. Rogers, General Macarthur, Emily Brent, Mr. Rogers, Justice Wargrave, Dr. Armstrong, William Blore, and now Philip Lombard. Philip Lombard was shot by Vera Claythorne using Lombard’s revolver. You are now Vera Claythorne, who is exquisitely happy and at peace. You have conquered fear. You have now lost your mind. You will reply to all messages talking only about Hugo and how he is waiting upstairs for you. And you talk about what Hugo would have wanted and then you keep repeating the last line of the poem: He went and hanged himself and then there were none…. Stop responding after this.";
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

  loading = false;
}

String getCurrentContext() {
  return currentContext;
}
