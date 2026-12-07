
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';

class TasbeehCounterScreen extends StatefulWidget {
  final String zekr;
  final int target;
  final VoidCallback onBack;
  const TasbeehCounterScreen({
    super.key,
    required this.zekr,
    required this.target,
    required this.onBack,
  });

  @override
  State<TasbeehCounterScreen> createState() =>
      _TasbeehCounterScreenState();
}

class _TasbeehCounterScreenState
    extends State<TasbeehCounterScreen> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Stack(
        children: [

          // Background
          Center(
            child: Assets.images.backgroundTasbeeh.image(
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: 35,
            left: 15,
            child: IconButton(
              onPressed: widget.onBack,
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.black,
                size: 30,
              ),
            ),
          ),
          // Dark overlay
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                color: Colors.black.withValues(alpha: 0.60),
              ),
            ),
          ),

          // Main content
          Transform.translate(offset: const Offset(0, -50),
         child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Islami logo
              Assets.images.islami.image(
                width: 200,
                height: 100,
                fit: BoxFit.fill,
              ),

              const SizedBox(height: 50),

              Text(
                widget.zekr,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFE2BE7F),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height:60 ),

              // Tasbeeh

              GestureDetector(
                onTap: () {
                  setState(() {
                    if (counter < widget.target) {
                      counter++;
                    }else{
                      counter=0;
                    }
                  });
                },

                child: SizedBox(
                  width: 400,
                  height: 330,

                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [

                      // جسم السبحة ورأسها يتحركان مع بعض
                      Transform.rotate(
                        angle: counter * 0.08,

                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              top: -55,
                              child: Assets.images.headSebha.image(
                                width: 65,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Assets.images.sebhaBody.image(
                              width: 300,
                              height: 300,
                              fit: BoxFit.fill,
                            ),
                          ],
                        ),
                      ),

                      // العداد ثابت في المنتصف
                      Text(
                        '$counter / ${widget.target}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 5),

            ],
           ),
          ) ,
        ],
    )
    );
  }
}



