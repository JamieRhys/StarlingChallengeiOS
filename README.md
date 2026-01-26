# StarlingChallengeiOS

### Table of Contents

1. [About the Project](#about-the-project)
2. [Built Using](#built-using)
3. [Getting Started](#getting-started)
4. [The Challenge](#the-challenge)

## About the Project

`StarlingChallengeiOS` is a demo application that digests the API provided by Starling Bank and display an easy to use interface. It will initially allow the user to use a "Round-Up" feature that is actually present in the Starling Bank app. More on this later.

## Built Using

- This project uses Swift as its main language along with UIKit for defining and building the user interface and SnapKit to manage the UI constraints.
- The API it uses is provided by Starling Bank [here](https://developer.starlingbank.com/docs). This API allows us to consume and show financial information relating to a user if they hold a BCA/JCA/STA or PCA with Starling Bank.
- For project creation and maintanence and dependency management, [Tuist](https://docs.tuist.dev/pt/) has been chosen as Cocoapods is no longer maintained by its developer.
- For networking, [Alamofire](https://github.com/Alamofire/Alamofire) is used as the main interface.
- For persistence, I am using [RealmSwift](https://github.com/realm/realm-swift). This is an industry standard library maintained by MongoDB, and is a "Mobile database that runs directly inside phones, tables or wearables".
- For testing, I'm using the standard XCTest as the main library and [Cuckoo](https://github.com/Brightify/Cuckoo) as the mocking library to make testing easier and more controllable.

## Getting Started

This project is designed for iOS and has been created using MacOS. As such a MacOS laptop is necessary to build and run the project.

1. Tuist also needs to be installed on the device as well. See [here](https://docs.tuist.dev/en/guides/quick-start/install-tuist) to see how to do this.
2. Clone the repository onto the device.
3. In terminal, navigate to the working directory using ```cd```.
4. use the following commands:
   - ```tuist install```
   - ```tuist generate``` 
5. Create an account on [Starling API](https://developer.starlingbank.com) if you haven't already, otherwise, login and create a test application in the sandbox. Then create a new customer and copy the ```access token```
6. In Xcode, open ```Projects/Core/Sources/Data/Remote/ApiKeys/StarlingBankApiKeys.swift``` either in the navigator pane or by doing ```cmd + shift + o``` and typing ```StarlingBankApiKeys```
7. Paste in the ```access token``` into the double quotes of ```static var accessToken```.
8. Launch the project by pressing ```cmd + R```

## The Challenge

At Starling Bank, as part of the interview process, they "take home test" which consists of a design brief with brief instructions of what they want you to acheive. For this, challenge, they want me to implement a "Round-Up" feature using the Starling Bank API that is available to all customers and partners. The feature consists of taking all transactions in a given week and round them up to the nearest pound. As an example, they give the customer spending £4.35, £5.20 and £0.87, giving a total of £1.58. The total amount should then be transferred to the "Round-Up" saving space.

## In Action!
Here's a video of the app in action. It shows what happens when there is no space created and then when a space exists already.

https://github.com/user-attachments/assets/7cfd34a1-20f9-4dc1-8a33-a8086b010b0a

https://github.com/user-attachments/assets/75f19198-1357-40e0-baef-d874f33b67cf

Here's the result in the API portal:

| Before | After |
:--- | :--- |
| <img width="617" height="398" alt="Screenshot 2026-01-26 at 22 19 22" src="https://github.com/user-attachments/assets/3970921f-bb30-4444-aea6-1fe238171e8b" /> | <img width="644" height="459" alt="Screenshot 2026-01-26 at 22 19 37" src="https://github.com/user-attachments/assets/4ed03374-2d39-4b5d-b1ba-0c6c24e40c64" /> |
