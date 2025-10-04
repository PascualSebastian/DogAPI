## API Used
The API I used is the Dog CEO API.
Here is an example endpoint: https://dog.ceo/api/breeds/image/random <br><br>
Return JSON example: <br>
```
{
  "message": "https://images.dog.ceo/breeds/hound-afghan/n02088094_1003.jpg",
  "status": "success"
}
```
## How to run <br>
1. Ensure Flutter is installed on your machine 
2. Copy the app code into a new Flutter project and paste it into main.dart <br>
      a. To create a new Flutter project, just _flutter create app_name_ and then *cd app_name* <br>
3. Open pubsepc.yaml and add the http dependency <br>
```
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
```
4. Run dependencies install using *flutter pub* get <br>
5. Run the app using *flutter run* in the command line
6. Select the device of your choice
7. Click the fetch button to get a random dog image!
## User Action
I added two buttons: a refresh button at the top right and a ‘fetch another dog’ button under the random image. Both serve the same purpose, and that is to get a random dog image.
## Edge Case
Edge Case: API request fails due to network issues or server errors <br>
Handling:
* The app shows an error message: “Oops! Something went wrong.”
* Displays a Retry button to allow the user to fetch again
* Prevents the app from crashing and provides a way to recover

## Loom Link:
https://www.loom.com/share/8c3671f48e724c71ba05b9f71d4e7466

## Github Repository Link:
https://github.com/PascualSebastian/DogAPI

