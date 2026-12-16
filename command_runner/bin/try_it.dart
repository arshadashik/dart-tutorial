import 'package:command_runner/src/arguments.dart';

void main (){

  var results = ArgResults();
  results.command = 'search';
  results.commandArg = 'dart';
  results.options[Option('verbose', type: OptionType.flag)] = true;
  results.options[Option('check', type: OptionType.flag)] = false;
  results.options[Option('limit', type: OptionType.option)] = 'output';
  print(results.flag('limit'));
  print(results.hasOption('limit'));
}