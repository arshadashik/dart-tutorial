import 'package:command_runner/command_runner.dart';

const version = '0.01';

void main() {
  final verboseOption = Option(
    'verbose',
    type: OptionType.flag,
    abbr: 'v',
    help: 'Display extra loggin information',
  );

  print('Defined option: ${verboseOption.name}');
  print('Usage ${verboseOption.usage}');
}

// void searchWikipedia(List<String>? arguments) async{
//   final String articleTitle;

//   if (arguments == null || arguments.isEmpty){
//     print('Please provide an article title.');
//     final inputFromStdin = stdin.readLineSync();
//     if (inputFromStdin == null || inputFromStdin.isEmpty){
//       print("Input text not provided");
//       return;
//     }
//     articleTitle = inputFromStdin;

//   } 
//   else {
//     articleTitle = arguments.join(' ');
//   }

//   print('Looking up for article: "$articleTitle".');

//   var articleContent = await getWikipediaArticle(articleTitle);
//   print(articleContent);

// }

// void printUsage(){
//   print(
//     "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'"
//   );
// }

// Future<String> getWikipediaArticle(String articleTitle) async{
//   final url = Uri.https(
//     'en.wikipedia.org',
//     '/api/rest_v1/page/summary/$articleTitle',
//   );

//   final response = await http.get(url);

//   if (response.statusCode == 200) {
//     return response.body;
//   }

//   return 'Error Failed to fetch article "$articleTitle". Status Code: ${response.statusCode}';

// }