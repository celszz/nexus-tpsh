import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus_tpsh/shared/widgets/scaffold_header.dart';
import 'package:flutter/services.dart';

class ConnectionError extends StatelessWidget {
  final VoidCallback onRetry;
  const ConnectionError({
    super.key,
    required this.onRetry
  });

  void _copyReport() async {
    await Clipboard.setData(ClipboardData(text: "STAGE: HEALTH CHECKING\nERROR CODE: REQ_ENDPOINTS_UNAVAILABLE"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScaffoldHeader.build(text: "Ошибка соединения"),
      body: Center(
          child: Container(
            padding: EdgeInsetsGeometry.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 50, width: 1,),
                Icon(Icons.error_outline_rounded, size: 80, color: Theme.of(context).colorScheme.error),
                SizedBox(height: 10, width: 1,),
                Text("Не удалось подключиться к серверам приложения!", style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center,),
                SizedBox(height: 5, width: 1,),
                Text("Обратитесь в поддержку, проверьте интернет соединение или повторите позже.", style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center,),
                SizedBox(height: 30, width: 1,),
                SizedBox(height: 55, width: 200, child: TextButton(onPressed: onRetry,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateColor.resolveWith((state){
                      return Theme.of(context).colorScheme.tertiaryContainer;
                    }),
                  ),
                  child: Text("Повторить\nпроверку", style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),),
                ),
                SizedBox(height: 10, width: 1,),
                SizedBox(height: 55, width: 200, child: TextButton(onPressed: _copyReport,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateColor.resolveWith((state){
                      return Theme.of(context).colorScheme.tertiaryContainer;
                    }),
                  ),
                  child: Text("Скопировать\nрепорт", style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),),
                ),
                SizedBox(height: 10, width: 1,),
                Text("Код ошибки для поддержки:\nREQ_ENDPOINTS_UNAVAILABLE", style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),

              ],
            ),
          )
      ),
    );
  }
}

