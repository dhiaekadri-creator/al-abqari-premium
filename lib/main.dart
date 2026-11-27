import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const AbqariApp());

const gold = Color(0xFFD8B56A);
const bg = Color(0xFF0B0D12);

class Riddle {
  final String category, question, answer, hint;
  const Riddle(this.category, this.question, this.answer, this.hint);
}

const riddles = <Riddle>[
  Riddle('منطق', 'ما الشيء الذي كلما أخذت منه كبر؟', 'الحفرة', 'تجده في الأرض'),
  Riddle('ذكاء', 'له أسنان ولا يعض، ما هو؟', 'المشط', 'تستعمله لترتيب الشعر'),
  Riddle('كلمات', 'ما الشيء الذي يكتب ولا يقرأ؟', 'القلم', 'أداة مدرسية'),
  Riddle('منطق', 'يمشي بلا قدمين ويبكي بلا عينين، ما هو؟', 'السحاب', 'تراه في السماء'),
  Riddle('علوم', 'ما الكوكب المعروف بالكوكب الأحمر؟', 'المريخ', 'لونه يميل إلى الأحمر'),
  Riddle('حساب', 'عدد إذا ضربته في نفسه ثم أضفت إليه نفسه كان 12؟', '3', '3×3 + 3'),
  Riddle('ذكاء', 'ما الذي له عين واحدة ولا يرى؟', 'الإبرة', 'تستعمل في الخياطة'),
  Riddle('منطق', 'شيء موجود في القرن مرة وفي الدقيقة مرتين ولا يوجد في الساعة؟', 'حرف القاف', 'فكر في الحروف'),
  Riddle('كلمات', 'ما الكلمة التي ينطقها الجميع خطأ؟', 'خطأ', 'اقرأ السؤال جيداً'),
  Riddle('علوم', 'ما الغاز الذي تحتاجه معظم الكائنات للتنفس؟', 'الأكسجين', 'رمزه O2'),
  Riddle('منطق', 'بيت بلا أبواب ولا نوافذ، ما هو؟', 'بيت الشعر', 'ليس بيتاً حقيقياً'),
  Riddle('ذكاء', 'ما الشيء الذي أمامك دائماً ولا تستطيع رؤيته؟', 'المستقبل', 'لم يأت بعد'),
  Riddle('حساب', 'كم شهراً في السنة يحتوي على 28 يوماً؟', '12', 'كلها تحتوي على الأقل'),
  Riddle('منطق', 'ما الشيء الذي إذا وضعته في الماء لا يبتل؟', 'الظل', 'ينتج عن حجب الضوء'),
  Riddle('علوم', 'ما أكبر عضو في جسم الإنسان؟', 'الجلد', 'يغطي الجسم'),
  Riddle('ذكاء', 'شيء كلما زاد نقص، ما هو؟', 'العمر المتبقي', 'فكر في مرور الزمن'),
  Riddle('كلمات', 'ما الشيء الذي يسمع بلا أذن ويتكلم بلا لسان؟', 'الهاتف', 'تتواصل به'),
  Riddle('منطق', 'له رقبة وليس له رأس، ما هو؟', 'القارورة', 'تحفظ فيها السوائل'),
  Riddle('حساب', 'إذا كان لديك 5 تفاحات وأخذت 2، كم تفاحة معك؟', '2', 'أنت أخذت اثنتين'),
  Riddle('ذكاء', 'ما الشيء الذي لا يدخل إلا إذا ضُرب على رأسه؟', 'المسمار', 'أداة تثبيت'),
];

class AbqariApp extends StatelessWidget {
  const AbqariApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'العبقري',
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: gold, secondary: gold, surface: Color(0xFF151922)),
      textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Arial'),
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget { const HomePage({super.key}); @override State<HomePage> createState()=>_HomePageState(); }
class _HomePageState extends State<HomePage> {
  int points=0, solved=0, index=0, hints=0;
  final input=TextEditingController();
  bool hintShown=false, solvedThis=false;
  @override void initState(){super.initState(); _load();}
  Future<void> _load() async { final p=await SharedPreferences.getInstance(); setState((){points=p.getInt('points')??0; solved=p.getInt('solved')??0; index=p.getInt('index')??0; index%=riddles.length;}); }
  Future<void> _save() async {final p=await SharedPreferences.getInstance(); await p.setInt('points',points); await p.setInt('solved',solved); await p.setInt('index',index);}
  Riddle get current=>riddles[index];
  void check(){ if(solvedThis)return; final a=input.text.trim().toLowerCase().replaceAll('أ','ا').replaceAll('إ','ا').replaceAll('آ','ا').replaceAll('ة','ه').replaceAll(' ',''); final b=current.answer.toLowerCase().replaceAll('أ','ا').replaceAll('إ','ا').replaceAll('آ','ا').replaceAll('ة','ه').replaceAll(' ',''); if(a==b){setState((){solvedThis=true; solved++; points+= hints==0?10:hints==1?9:hints==2?7:5;});_save(); showDialog(context:context,builder:(_)=>AlertDialog(backgroundColor:const Color(0xFF1A202B),title:const Text('إجابة صحيحة!',textAlign:TextAlign.center),content:Text('أحسنت! ربحت ${hints==0?10:hints==1?9:hints==2?7:5} نقاط.',textAlign:TextAlign.center),actions:[TextButton(onPressed:(){Navigator.pop(context);next();},child:const Text('اللغز التالي'))]));}else{ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('إجابة غير صحيحة، حاول مرة أخرى')));}}
  void next(){setState((){index=(index+1)%riddles.length;input.clear();hints=0;hintShown=false;solvedThis=false;});_save();}
  @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
    Row(children:[Container(width:48,height:48,decoration:BoxDecoration(color:gold.withOpacity(.13),borderRadius:BorderRadius.circular(16),border:Border.all(color:gold.withOpacity(.4))),child:const Icon(Icons.psychology_alt_rounded,color:gold,size:30)),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('العبقري',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),Text('اختبر حدود ذكائك',style:TextStyle(color:Colors.white54))])),IconButton(onPressed:(){showAboutDialog(context:context,applicationName:'العبقري',applicationVersion:'1.0');},icon:const Icon(Icons.info_outline,color:gold))]),
    const SizedBox(height:24),Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF242A35),Color(0xFF141820)]),borderRadius:BorderRadius.circular(24),border:Border.all(color:gold.withOpacity(.25))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('رصيدك الحالي',style:TextStyle(color:Colors.white60)),const SizedBox(height:6),Row(children:[Text('$points',style:const TextStyle(fontSize:36,fontWeight:FontWeight.w800,color:gold)),const SizedBox(width:8),const Icon(Icons.stars_rounded,color:gold)]),const SizedBox(height:16),Row(children:[_stat('الألغاز المحلولة','$solved'),_stat('المستوى',solved<5?'مبتدئ':solved<15?'ذكي':'عبقري')])]),
    const SizedBox(height:26),Row(children:[const Expanded(child:Text('تحدّي اليوم',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold))),Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),decoration:BoxDecoration(color:gold.withOpacity(.13),borderRadius:BorderRadius.circular(30)),child:Text(current.category,style:const TextStyle(color:gold,fontWeight:FontWeight.bold)))]),
    const SizedBox(height:12),Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(color:const Color(0xFF151922),borderRadius:BorderRadius.circular(24),border:Border.all(color:Colors.white.withOpacity(.06))),child:Column(children:[Container(width:64,height:64,decoration:BoxDecoration(color:gold.withOpacity(.12),shape:BoxShape.circle),child:const Icon(Icons.lightbulb_outline_rounded,color:gold,size:32)),const SizedBox(height:20),Text(current.question,textAlign:TextAlign.center,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w600,height:1.6)),const SizedBox(height:20),TextField(controller:input,textAlign:TextAlign.center,decoration:InputDecoration(hintText:'اكتب إجابتك هنا',filled:true,fillColor:bg,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide.none))),const SizedBox(height:14),SizedBox(width:double.infinity,height:52,child:FilledButton(style:FilledButton.styleFrom(backgroundColor:gold,foregroundColor:bg,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(14))),onPressed:check,child:const Text('تحقّق من الإجابة',style:TextStyle(fontSize:16,fontWeight:FontWeight.bold)))),const SizedBox(height:8),TextButton.icon(onPressed:(){if(hints>=3){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('استعملت كل التلميحات')));return;}setState((){hints++;hintShown=true;});},icon:const Icon(Icons.tips_and_updates_outlined,color:gold),label:Text('تلميح ${hints+1}/3',style:const TextStyle(color:gold))),if(hintShown)Container(width:double.infinity,padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:gold.withOpacity(.08),borderRadius:BorderRadius.circular(12)),child:Text(current.hint,textAlign:TextAlign.center,style:const TextStyle(color:gold))) ])),
    const SizedBox(height:20),OutlinedButton.icon(onPressed:next,icon:const Icon(Icons.skip_next_rounded),label:const Text('تجاوز إلى اللغز التالي'),style:OutlinedButton.styleFrom(foregroundColor:Colors.white70,side:BorderSide(color:Colors.white.withOpacity(.12)),padding:const EdgeInsets.all(16))),const SizedBox(height:24),const Center(child:Text('فكّر بذكاء. اكتشف المستحيل.',style:TextStyle(color:Colors.white38,letterSpacing:1.1)))
  ])));
  Widget _stat(String title,String value)=>Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(color:Colors.white54,fontSize:12)),const SizedBox(height:4),Text(value,style:const TextStyle(fontWeight:FontWeight.bold,color:Colors.white))]));
}
