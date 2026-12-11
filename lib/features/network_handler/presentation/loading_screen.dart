import 'package:flutter/material.dart';
import 'package:nexus_tpsh/shared/widgets/scaffold_header.dart';
import 'package:flutter/services.dart';
enum LoadingScreenType {loading, error, unexpected}

class LoadingScreen extends StatelessWidget {
  final LoadingScreenType type;
  const LoadingScreen({super.key, required this.type});

  void _copyReport1() async{
    await Clipboard.setData(ClipboardData(text: "STAGE: HEALTH CHECKING\nERROR CODE: ERR_IN_AVAILABILITY_DATA"));
  }
  void _copyReport2() async{
    await Clipboard.setData(ClipboardData(text: "!CRITICAL!\nSTAGE: HEALTH CHECKING\nERROR CODE: CRITICAL_UNEXPECTED_ERROR_HDC"));
  }

  @override
  Widget build(BuildContext context) {
    if (type == LoadingScreenType.loading){
      return Scaffold(
        appBar: ScaffoldHeader.build(text: "Проверка доступа"),
        body: Container(
          padding: EdgeInsetsGeometry.all(30),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 20, width: 1,),
                SizedBox(height: 70, width: 70, child: CircularProgressIndicator()),
                SizedBox(height: 100, width: 1,),
                Text("Пожалуйста, подождите\nИдёт проверка доступности необходимых серверов\nЭто может занять до 30 секунд", style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center)
              ],
            ),
          ),
        ),
      );
    }else if(type == LoadingScreenType.error){
      return Scaffold(
        appBar: ScaffoldHeader.build(text: "Ошибка"),
        body: Center(
          child: Padding(padding: EdgeInsetsGeometry.all(30), child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50, width: 1,),
              Icon(Icons.error_outline_rounded, size: 80, color: Theme.of(context).colorScheme.error),
              SizedBox(height: 10, width: 1,),
              Text("Ошибка в полученных данных доступности серверов.", style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center,),
              SizedBox(height: 10, width: 1,),
              Text("Ошибка не исправится через время.\nПожалуйста,\nобратитесь в поддержку.", style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center,),
              SizedBox(height: 20, width: 1,),
              SizedBox(height: 55, width: 200, child: TextButton(onPressed: _copyReport1,
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.resolveWith((state){
                    return Theme.of(context).colorScheme.tertiaryContainer;
                  }),
                ),
                child: Text("Скопировать\nрепорт", style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),),
              ),
              SizedBox(height: 20, width: 1,),
              Text("Код ошибки для поддержки:\nERR_IN_AVAILABILITY_DATA", style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
            ],
          ),),
        ),
      );
    }
    return Scaffold(
      appBar: ScaffoldHeader.build(text: "Критическая ошибка"),
      body: Center(
        child: Container(
          padding: EdgeInsetsGeometry.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50, width: 1,),
              Icon(Icons.error_outline_rounded, size: 80, color: Theme.of(context).colorScheme.error),
              SizedBox(height: 10, width: 1,),
              Text("Произошла критическая непредвиденная ошибка.", style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center,),
              SizedBox(height: 10, width: 1,),
              Text("Вы не должны были видеть этот экран.\nСрочно обратитесь в поддержку!\nВозможно временное отключение работы приложения", style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center,),
              SizedBox(height: 20, width: 1,),
              SizedBox(height: 55, width: 200, child: TextButton(onPressed: _copyReport2,
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.resolveWith((state){
                    return Theme.of(context).colorScheme.tertiaryContainer;
                  }),
                ),
                child: Text("Скопировать\nрепорт", style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),),
              ),
              SizedBox(height: 20, width: 1,),
              Text("Код ошибки для поддержки:\nCRITICAL_UNEXPECTED_ERROR_HDC", style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
            ],
          ),
        ),
      ),
    );
  }
}
