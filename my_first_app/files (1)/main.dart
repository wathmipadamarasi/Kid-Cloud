import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const KidCloudApp());
}

// ════════════════════════════════════════════════
//   THEME TOKENS
// ════════════════════════════════════════════════
class AppTheme {
  final Color bg, surface, card, card2, border, text, sub, muted;
  final Color cyan, cyanD, blue, indigo, green, red, orange, yellow, pink;

  const AppTheme({
    required this.bg, required this.surface, required this.card, required this.card2,
    required this.border, required this.text, required this.sub, required this.muted,
    required this.cyan, required this.cyanD, required this.blue, required this.indigo,
    required this.green, required this.red, required this.orange, required this.yellow,
    required this.pink,
  });

  static const dark = AppTheme(
    bg: Color(0xFF07090F), surface: Color(0xFF0D1520), card: Color(0xFF111D2E), card2: Color(0xFF182438),
    border: Color(0xFF1E2F48), text: Color(0xFFEEF4FF), sub: Color(0xFF6B85A8), muted: Color(0xFF2E4060),
    cyan: Color(0xFF00E5C8), cyanD: Color(0xFF00B09E), blue: Color(0xFF2B7EFF), indigo: Color(0xFF6366F1),
    green: Color(0xFF22D67A), red: Color(0xFFFF3E5E), orange: Color(0xFFFF7D3E), yellow: Color(0xFFFFD060),
    pink: Color(0xFFFF6EB4),
  );

  static const light = AppTheme(
    bg: Color(0xFFF0F4FA), surface: Color(0xFFFFFFFF), card: Color(0xFFFFFFFF), card2: Color(0xFFEBF0FA),
    border: Color(0xFFD5E0F0), text: Color(0xFF0D1828), sub: Color(0xFF5A708A), muted: Color(0xFFB8CADA),
    cyan: Color(0xFF0096A0), cyanD: Color(0xFF007880), blue: Color(0xFF1A5FD4), indigo: Color(0xFF4F46E5),
    green: Color(0xFF16A85E), red: Color(0xFFE02050), orange: Color(0xFFD9620A), yellow: Color(0xFFC49200),
    pink: Color(0xFFC0308A),
  );
}

// ════════════════════════════════════════════════
//   DATA MODELS
// ════════════════════════════════════════════════
class KidData {
  final int id;
  final String name;
  final int age;
  final String avatar;
  final Color color;
  final int battery;
  final int steps;
  final String status;
  final String last;
  final String school;
  final String device;
  final bool online;

  const KidData({
    required this.id, required this.name, required this.age, required this.avatar,
    required this.color, required this.battery, required this.steps, required this.status,
    required this.last, required this.school, required this.device, required this.online,
  });

  KidData copyWith({String? name, String? avatar, Color? color, int? battery, int? steps,
    String? status, String? last, String? school, String? device, bool? online}) {
    return KidData(
      id: id, name: name ?? this.name, age: age, avatar: avatar ?? this.avatar,
      color: color ?? this.color, battery: battery ?? this.battery, steps: steps ?? this.steps,
      status: status ?? this.status, last: last ?? this.last, school: school ?? this.school,
      device: device ?? this.device, online: online ?? this.online,
    );
  }
}

final kidsData = [
  const KidData(id:1,name:"Emma",age:9,avatar:"👧",color:Color(0xFF00E5C8),battery:78,steps:4320,status:"At School",last:"2 min ago",school:"SK Damansara",device:"KC-A2F3",online:true),
  const KidData(id:2,name:"Liam",age:7,avatar:"👦",color:Color(0xFF2B7EFF),battery:45,steps:2100,status:"At Home",last:"Just now",school:"SK Damansara",device:"KC-B8C1",online:true),
];

// ════════════════════════════════════════════════
//   MAIN APP
// ════════════════════════════════════════════════
class KidCloudApp extends StatefulWidget {
  const KidCloudApp({super.key});
  @override State<KidCloudApp> createState() => _KidCloudAppState();
}

class _KidCloudAppState extends State<KidCloudApp> {
  bool dark = true;
  String screen = "splash";
  KidData? activeChild;
  List<KidData> children = List.from(kidsData);

  AppTheme get T => dark ? AppTheme.dark : AppTheme.light;

  void go(String s) => setState(() => screen = s);
  void setChild(KidData c) => setState(() => activeChild = c);
  void addChild(KidData c) => setState(() => children = [...children, c]);
  void toggleTheme() => setState(() => dark = !dark);

  static const mainScreens = ["dashboard","map","notifs","settings"];
  static const hideHeaderScreens = ["splash","onboard0","onboard1","onboard2","welcome","login","signup"];

  bool get showNav => mainScreens.contains(screen);
  bool get hideHeader => hideHeaderScreens.contains(screen);

  Widget get currentScreen {
    switch (screen) {
      case "splash":        return SplashScreen(go: go, T: T);
      case "onboard0":      return OnboardScreen(idx: 0, go: go, T: T);
      case "onboard1":      return OnboardScreen(idx: 1, go: go, T: T);
      case "onboard2":      return OnboardScreen(idx: 2, go: go, T: T);
      case "welcome":       return WelcomeScreen(go: go, T: T);
      case "signup":        return SignupScreen(go: go, T: T);
      case "login":         return LoginScreen(go: go, T: T);
      case "dashboard":     return DashboardScreen(go: go, setChild: setChild, children: children, T: T);
      case "map":
      case "tracking":      return TrackingScreen(child: activeChild, go: go, T: T);
      case "addchild":      return AddChildScreen(go: go, onAdd: addChild, T: T);
      case "safezone":      return SafeZoneScreen(go: go, T: T);
      case "sos":           return SOSScreen(go: go, T: T);
      case "route":         return RouteScreen(go: go, T: T);
      case "notifs":        return NotifsScreen(go: go, T: T);
      case "alerthistory":  return AlertHistoryScreen(go: go, T: T);
      case "connectdevice": return ConnectDeviceScreen(go: go, T: T);
      case "emergency":     return EmergencyScreen(go: go, T: T);
      case "notifpref":     return NotifPrefScreen(go: go, T: T);
      case "settings":      return SettingsScreen(go: go, dark: dark, setDark: (v) => setState(() => dark = v), T: T);
      default:              return DashboardScreen(go: go, setChild: setChild, children: children, T: T);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: GoogleFonts.dmSans().fontFamily),
      home: Scaffold(
        backgroundColor: dark ? const Color(0xFF03050A) : const Color(0xFFCBD8EC),
        body: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 375,
            height: 812,
            decoration: BoxDecoration(
              color: T.bg,
              borderRadius: BorderRadius.circular(48),
              boxShadow: dark
                ? [BoxShadow(color: Colors.black.withOpacity(0.9), blurRadius: 120, offset: const Offset(0,60))]
                : [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 80, offset: const Offset(0,40))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(48),
              child: Column(
                children: [
                  // Status bar
                  _StatusBar(T: T, dark: dark),
                  // App top bar
                  if (!hideHeader) _AppTopBar(T: T, dark: dark, onToggleTheme: toggleTheme),
                  // Screen
                  Expanded(child: currentScreen),
                  // Bottom nav
                  if (showNav) BottomNav(screen: screen, go: go, T: T),
                  // Home indicator
                  _HomeIndicator(T: T),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  final AppTheme T;
  final bool dark;
  const _StatusBar({required this.T, required this.dark});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      color: T.bg,
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("9:41", style: TextStyle(color: T.text, fontSize: 12, fontWeight: FontWeight.w700)),
          Container(
            width: 112, height: 20,
            decoration: BoxDecoration(
              color: dark ? const Color(0xFF0a0a0a) : const Color(0xFFE0E8F0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width:8,height:8,decoration:BoxDecoration(shape:BoxShape.circle,color:dark?const Color(0xFF1a1a1a):const Color(0xFFC0D0E0))),
                const SizedBox(width:4),
                Container(width:52,height:6,decoration:BoxDecoration(color:dark?const Color(0xFF1a1a1a):const Color(0xFFC0D0E0),borderRadius:BorderRadius.circular(4))),
              ],
            ),
          ),
          Text("●●● ▪", style: TextStyle(color: T.sub, fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _AppTopBar extends StatelessWidget {
  final AppTheme T;
  final bool dark;
  final VoidCallback onToggleTheme;
  const _AppTopBar({required this.T, required this.dark, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      color: T.bg,
      padding: const EdgeInsets.fromLTRB(18,5,18,8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: T.border)),
      ),
      child: Row(
        children: [
          Container(
            width:28,height:28,
            decoration:BoxDecoration(borderRadius:BorderRadius.circular(8),
              gradient:LinearGradient(colors:[T.cyan,T.blue],begin:Alignment.topLeft,end:Alignment.bottomRight)),
            child: const Center(child: Text("☁️",style:TextStyle(fontSize:14))),
          ),
          const SizedBox(width:8),
          RichText(text: TextSpan(
            style: TextStyle(fontSize:17,fontWeight:FontWeight.w900,letterSpacing:-0.5,color:T.text),
            children: [const TextSpan(text:"Kid"), TextSpan(text:"Cloud",style:TextStyle(color:T.cyan))],
          )),
          const Spacer(),
          Pill(color: T.yellow, label: "✨ Premium"),
          const SizedBox(width:6),
          GestureDetector(
            onTap: onToggleTheme,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal:8,vertical:4),
              decoration: BoxDecoration(color:T.card2,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(8)),
              child: Text(dark?"☀️":"🌙", style: const TextStyle(fontSize:13)),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeIndicator extends StatelessWidget {
  final AppTheme T;
  const _HomeIndicator({required this.T});
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds:400),
    color: T.bg,
    padding: const EdgeInsets.fromLTRB(0,6,0,10),
    child: Center(child: Container(width:112,height:4,decoration:BoxDecoration(color:T.border,borderRadius:BorderRadius.circular(4)))),
  );
}

// ════════════════════════════════════════════════
//   SHARED WIDGETS
// ════════════════════════════════════════════════
class Pill extends StatelessWidget {
  final Color color;
  final String label;
  final Color? bg;
  const Pill({super.key, required this.color, required this.label, this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal:9,vertical:3),
      decoration: BoxDecoration(
        color: bg ?? color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(label, style: TextStyle(color:color,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:0.4)),
    );
  }
}

enum BtnVariant { primary, outline, ghost, danger, soft }

class AppBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final BtnVariant variant;
  final AppTheme T;
  final EdgeInsets? padding;
  final double? width;

  const AppBtn({super.key, required this.label, this.onTap, this.variant=BtnVariant.primary,
    required this.T, this.padding, this.width});

  @override
  Widget build(BuildContext context) {
    Decoration decoration;
    Color textColor;
    switch (variant) {
      case BtnVariant.outline:
        decoration = BoxDecoration(color:Colors.transparent,borderRadius:BorderRadius.circular(14),border:Border.all(color:T.cyan,width:2));
        textColor = T.cyan;
        break;
      case BtnVariant.ghost:
        decoration = BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(14),border:Border.all(color:T.border,width:1.5));
        textColor = T.text;
        break;
      case BtnVariant.danger:
        decoration = BoxDecoration(borderRadius:BorderRadius.circular(14),gradient:LinearGradient(colors:[T.red,const Color(0xFFB01838)],begin:Alignment.topLeft,end:Alignment.bottomRight));
        textColor = Colors.white;
        break;
      case BtnVariant.soft:
        decoration = BoxDecoration(color:T.cyan.withOpacity(0.09),borderRadius:BorderRadius.circular(14),border:Border.all(color:T.cyan.withOpacity(0.25),width:1.5));
        textColor = T.cyan;
        break;
      default:
        decoration = BoxDecoration(borderRadius:BorderRadius.circular(14),gradient:LinearGradient(colors:[T.cyan,T.blue],begin:Alignment.topLeft,end:Alignment.bottomRight));
        textColor = Colors.white;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        padding: padding ?? const EdgeInsets.symmetric(horizontal:16,vertical:13),
        decoration: decoration,
        child: Center(child: Text(label, style: TextStyle(color:textColor,fontSize:14,fontWeight:FontWeight.w700,letterSpacing:0.1))),
      ),
    );
  }
}

class AppInput extends StatelessWidget {
  final String? label;
  final String placeholder;
  final String icon;
  final String? value;
  final ValueChanged<String>? onChanged;
  final AppTheme T;
  final bool obscure;
  final String? rightIcon;
  final TextInputType? keyboardType;

  const AppInput({super.key, this.label, required this.placeholder, required this.icon,
    this.value, this.onChanged, required this.T, this.obscure=false, this.rightIcon, this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.6)),
          const SizedBox(height:5),
        ],
        Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              decoration: BoxDecoration(color:T.card2,border:Border.all(color:T.border,width:1.5),borderRadius:BorderRadius.circular(12)),
              child: TextField(
                controller: value != null ? (TextEditingController(text:value)..selection=TextSelection.collapsed(offset:value!.length)) : null,
                onChanged: onChanged,
                obscureText: obscure,
                keyboardType: keyboardType,
                style: TextStyle(color:T.text,fontSize:14),
                decoration: InputDecoration(
                  hintText: placeholder,
                  hintStyle: TextStyle(color:T.muted),
                  contentPadding: EdgeInsets.fromLTRB(42, 12, rightIcon!=null?40:14, 12),
                  border: InputBorder.none,
                ),
              ),
            ),
            Positioned(left:13, child: Text(icon, style: const TextStyle(fontSize:16))),
            if (rightIcon != null) Positioned(right:13, child: Text(rightIcon!, style: TextStyle(fontSize:18, color:T.sub))),
          ],
        ),
        const SizedBox(height:14),
      ],
    );
  }
}

class BackBtn extends StatelessWidget {
  final VoidCallback onTap;
  final AppTheme T;
  const BackBtn({super.key, required this.onTap, required this.T});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width:36,height:36,
      decoration:BoxDecoration(color:T.card2,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(12)),
      child:Center(child:Text("‹",style:TextStyle(color:T.text,fontSize:22,fontWeight:FontWeight.w400))),
    ),
  );
}

class TopBar extends StatelessWidget {
  final String title;
  final String? sub;
  final VoidCallback? onBack;
  final Widget? rightEl;
  final AppTheme T;
  const TopBar({super.key,required this.title,this.sub,this.onBack,this.rightEl,required this.T});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:18),
      child: Row(
        children: [
          if (onBack != null) ...[BackBtn(onTap:onBack!,T:T), const SizedBox(width:10)],
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,style:TextStyle(color:T.text,fontSize:17,fontWeight:FontWeight.w800)),
              if(sub!=null) Text(sub!,style:TextStyle(color:T.sub,fontSize:11)),
            ],
          )),
          if (rightEl != null) rightEl!,
        ],
      ),
    );
  }
}

class AppToggle extends StatelessWidget {
  final bool on;
  final VoidCallback onToggle;
  final Color? color;
  final AppTheme T;
  const AppToggle({super.key,required this.on,required this.onToggle,this.color,required this.T});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds:300),
        width:46,height:26,
        decoration:BoxDecoration(color:on?(color??T.cyan):T.muted,borderRadius:BorderRadius.circular(13)),
        child:Stack(children:[
          AnimatedPositioned(
            duration: const Duration(milliseconds:300),
            top:3,left:on?23:3,
            child:Container(width:20,height:20,decoration:BoxDecoration(shape:BoxShape.circle,color:Colors.white,boxShadow:[BoxShadow(color:Colors.black.withOpacity(0.3),blurRadius:4,offset:const Offset(0,1))])),
          ),
        ]),
      ),
    );
  }
}

class AppDivider extends StatelessWidget {
  final AppTheme T;
  const AppDivider({super.key,required this.T});
  @override Widget build(BuildContext context) => Container(height:1,color:T.border,margin:const EdgeInsets.symmetric(vertical:6));
}

// ════════════════════════════════════════════════
//   MAP SVG WIDGET (Flutter CustomPainter)
// ════════════════════════════════════════════════
class MapWidget extends StatelessWidget {
  final double height;
  final bool showRoute;
  final bool showZones;
  final bool showPin;
  final double selectedRadius;
  final AppTheme T;

  const MapWidget({super.key,this.height=200,this.showRoute=false,this.showZones=false,
    this.showPin=false,this.selectedRadius=150,required this.T});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(color:const Color(0xFF091422),borderRadius:BorderRadius.circular(16)),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          CustomPaint(
            size: Size(double.infinity,height),
            painter: _MapPainter(height:height,showRoute:showRoute,showZones:showZones,showPin:showPin,selectedRadius:selectedRadius),
          ),
          Positioned(top:8,left:8,child:Container(
            padding:const EdgeInsets.symmetric(horizontal:10,vertical:3),
            decoration:BoxDecoration(color:const Color(0xFF00E5C824),border:Border.all(color:const Color(0xFF00E5C844)),borderRadius:BorderRadius.circular(8)),
            child:const Text("● LIVE MAP",style:TextStyle(color:Color(0xFF00E5C8),fontSize:10,fontWeight:FontWeight.w700)),
          )),
          Positioned(top:8,right:8,child:Container(
            padding:const EdgeInsets.symmetric(horizontal:8,vertical:3),
            decoration:BoxDecoration(color:Colors.black.withOpacity(0.5),border:Border.all(color:const Color(0xFF1E2F4844)),borderRadius:BorderRadius.circular(8)),
            child:const Text("Powered by GPS",style:TextStyle(color:Color(0xFF6B85A8),fontSize:9)),
          )),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final double height;
  final bool showRoute, showZones, showPin;
  final double selectedRadius;

  _MapPainter({required this.height,required this.showRoute,required this.showZones,required this.showPin,required this.selectedRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = height;

    // Background
    final bgPaint = Paint()..shader = RadialGradient(
      colors:[const Color(0xFF0D2040),const Color(0xFF071020)],
      center:Alignment.center,
    ).createShader(Rect.fromLTWH(0,0,w,h));
    canvas.drawRect(Rect.fromLTWH(0,0,w,h),bgPaint);

    // Roads
    final roadPaint = Paint()..color = const Color(0xFF0E2440)..strokeCap = StrokeCap.butt;
    for (final r in [0.5,0.25,0.75]) {
      roadPaint.strokeWidth = r==0.5?14:8;
      canvas.drawLine(Offset(0,h*r),Offset(w,h*r),roadPaint);
    }
    final roadXPositions = [w*0.25,w*0.5,w*0.75];
    for (int i=0;i<roadXPositions.length;i++) {
      roadPaint.strokeWidth = i==1?12:7;
      canvas.drawLine(Offset(roadXPositions[i],0),Offset(roadXPositions[i],h),roadPaint);
    }

    // City blocks
    final blockPaint = Paint()..color = const Color(0xFF0C1C30);
    final blockBorderPaint = Paint()..color=const Color(0xFF0E2440)..style=PaintingStyle.stroke..strokeWidth=1;
    final blocks = [
      [0.024*w,8.0,0.2*w,h*0.18],[0.282*w,8.0,0.191*w,h*0.18],[0.524*w,8.0,0.191*w,h*0.18],[0.788*w,8.0,0.176*w,h*0.18],
      [0.024*w,h*0.3,0.2*w,h*0.15],[0.282*w,h*0.3,0.191*w,h*0.15],[0.524*w,h*0.3,0.191*w,h*0.15],[0.788*w,h*0.3,0.176*w,h*0.15],
      [0.024*w,h*0.55,0.2*w,h*0.18],[0.282*w,h*0.55,0.191*w,h*0.18],[0.788*w,h*0.55,0.176*w,h*0.18],
    ];
    for (final b in blocks) {
      final rr = RRect.fromRectAndRadius(Rect.fromLTWH(b[0],b[1],b[2],b[3]),const Radius.circular(5));
      canvas.drawRRect(rr,blockPaint);
      canvas.drawRRect(rr,blockBorderPaint);
    }

    // Safe zones
    if (showZones) {
      final homeZone = Paint()..color=const Color(0xFF22D67A).withOpacity(0.12);
      canvas.drawCircle(Offset(w*0.124,h*0.78),30,homeZone);
      final homeZoneBorder = Paint()..color=const Color(0xFF22D67A)..style=PaintingStyle.stroke..strokeWidth=1.5;
      canvas.drawCircle(Offset(w*0.124,h*0.78),30,homeZoneBorder);

      final schoolZone = Paint()..color=const Color(0xFF2B7EFF).withOpacity(0.12);
      canvas.drawCircle(Offset(w*0.706,h*0.22),34,schoolZone);
      final schoolZoneBorder = Paint()..color=const Color(0xFF2B7EFF)..style=PaintingStyle.stroke..strokeWidth=1.5;
      canvas.drawCircle(Offset(w*0.706,h*0.22),34,schoolZoneBorder);
    }

    // Route
    if (showRoute) {
      final routePaint = Paint()..color=const Color(0xFF00E5C8).withOpacity(0.85)..strokeWidth=2.5..style=PaintingStyle.stroke;
      final path = Path()
        ..moveTo(w*0.124,h*0.78)
        ..lineTo(w*0.25,h*0.5)
        ..lineTo(w*0.5,h*0.5)
        ..lineTo(w*0.706,h*0.22);
      canvas.drawPath(path,routePaint);

      for (final pt in [[w*0.124,h*0.78],[w*0.706,h*0.22]]) {
        final glowPaint = Paint()..color=const Color(0xFF00E5C8).withOpacity(0.31);
        canvas.drawCircle(Offset(pt[0],pt[1]),11,glowPaint);
        final dotPaint = Paint()..color=const Color(0xFF00E5C8);
        canvas.drawCircle(Offset(pt[0],pt[1]),6,dotPaint);
      }
    }

    // Child marker
    final markerGlow = Paint()..color=const Color(0xFF00E5C8).withOpacity(0.13);
    canvas.drawCircle(Offset(w*0.47,h*0.5),18,markerGlow);
    final markerDot = Paint()..color=const Color(0xFF00E5C8);
    canvas.drawCircle(Offset(w*0.47,h*0.5),10,markerDot);

    // Pin for zone creation
    if (showPin) {
      final pinCircle = Paint()..color=const Color(0xFFFF3E5E).withOpacity(0.09);
      canvas.drawCircle(Offset(w*0.5,h*0.45),selectedRadius/8,pinCircle);
      final pinBorder = Paint()..color=const Color(0xFFFF3E5E)..style=PaintingStyle.stroke..strokeWidth=1.5;
      canvas.drawCircle(Offset(w*0.5,h*0.45),selectedRadius/8,pinBorder);
    }

    // Text labels
    final tp = TextPainter(textDirection: TextDirection.ltr);
    if (showZones) {
      tp.text = const TextSpan(text:"🏠 HOME",style:TextStyle(color:Color(0xFF22D67A),fontSize:8,fontWeight:FontWeight.bold));
      tp.layout();
      tp.paint(canvas, Offset(w*0.124-tp.width/2,h*0.78-4));
      tp.text = const TextSpan(text:"🏫 SCHOOL",style:TextStyle(color:Color(0xFF2B7EFF),fontSize:8,fontWeight:FontWeight.bold));
      tp.layout();
      tp.paint(canvas, Offset(w*0.706-tp.width/2,h*0.22-4));
    }

    // Child emoji
    final emojiPainter = TextPainter(textDirection: TextDirection.ltr,
      text: const TextSpan(text:"👧",style:TextStyle(fontSize:10)));
    emojiPainter.layout();
    emojiPainter.paint(canvas, Offset(w*0.47-emojiPainter.width/2, h*0.5-emojiPainter.height/2));

    if (showPin) {
      final pinPainter = TextPainter(textDirection:TextDirection.ltr,
        text: const TextSpan(text:"📍",style:TextStyle(fontSize:22)));
      pinPainter.layout();
      pinPainter.paint(canvas, Offset(w*0.5-pinPainter.width/2, h*0.45-pinPainter.height-10));
    }
  }

  @override bool shouldRepaint(_) => true;
}

// ════════════════════════════════════════════════
//   BATTERY WIDGET
// ════════════════════════════════════════════════
class BatteryWidget extends StatelessWidget {
  final int pct;
  final AppTheme T;
  const BatteryWidget({super.key,required this.pct,required this.T});

  @override
  Widget build(BuildContext context) {
    final col = pct>50?T.green:pct>20?T.yellow:T.red;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width:22,height:11,
          child:Stack(children:[
            Container(width:22,height:11,decoration:BoxDecoration(border:Border.all(color:col,width:2),borderRadius:BorderRadius.circular(3))),
            Positioned(left:1,top:1,bottom:1,
              child:FractionallySizedBox(widthFactor:pct/100,
                child:Container(decoration:BoxDecoration(color:col,borderRadius:BorderRadius.circular(1))))),
            Positioned(right:-4,top:2.5,
              child:Container(width:3,height:6,decoration:BoxDecoration(color:col,borderRadius:const BorderRadius.horizontal(right:Radius.circular(2))))),
          ]),
        ),
        const SizedBox(width:4),
        Text("$pct%",style:TextStyle(color:col,fontSize:10,fontWeight:FontWeight.w700)),
      ],
    );
  }
}

// ════════════════════════════════════════════════
//   LOADING STATE
// ════════════════════════════════════════════════
class LoadingState extends StatefulWidget {
  final String message;
  final AppTheme T;
  const LoadingState({super.key,this.message="Loading...",required this.T});
  @override State<LoadingState> createState() => _LoadingStateState();
}

class _LoadingStateState extends State<LoadingState> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override void initState() { super.initState(); _ctrl = AnimationController(vsync:this,duration:const Duration(milliseconds:900))..repeat(); }
  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RotationTransition(turns:_ctrl,
          child:Container(width:48,height:48,
            decoration:BoxDecoration(shape:BoxShape.circle,
              border:Border.all(color:widget.T.cyan,width:3),
            ),
          ),
        ),
        const SizedBox(height:16),
        Text(widget.message,style:TextStyle(color:widget.T.sub,fontSize:13)),
      ],
    ),
  );
}

// ════════════════════════════════════════════════
//   EMPTY STATE
// ════════════════════════════════════════════════
class EmptyState extends StatelessWidget {
  final String icon, title, desc;
  final String? actionLabel;
  final VoidCallback? onAction;
  final AppTheme T;
  const EmptyState({super.key,required this.icon,required this.title,required this.desc,
    this.actionLabel,this.onAction,required this.T});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal:24,vertical:32),
      child: Column(
        mainAxisSize:MainAxisSize.min,
        children:[
          Container(
            width:90,height:90,
            decoration:BoxDecoration(
              color:T.cyan.withOpacity(0.07),
              borderRadius:BorderRadius.circular(28),
              border:Border.all(color:T.cyan.withOpacity(0.25),width:2,style:BorderStyle.solid),
            ),
            child:Center(child:Text(icon,style:const TextStyle(fontSize:42))),
          ),
          const SizedBox(height:20),
          Text(title,style:TextStyle(color:T.text,fontSize:17,fontWeight:FontWeight.w800)),
          const SizedBox(height:8),
          Text(desc,textAlign:TextAlign.center,style:TextStyle(color:T.sub,fontSize:13,height:1.7)),
          if(actionLabel!=null)...[
            const SizedBox(height:24),
            AppBtn(label:actionLabel!,onTap:onAction,T:T,width:null,padding:const EdgeInsets.symmetric(horizontal:28,vertical:11)),
          ],
        ],
      ),
    ),
  );
}

// ════════════════════════════════════════════════
//   BOTTOM NAV
// ════════════════════════════════════════════════
const navItems = [
  {"id":"dashboard","icon":"⊞","label":"Home"},
  {"id":"map","icon":"◉","label":"Map"},
  {"id":"notifs","icon":"🔔","label":"Alerts"},
  {"id":"settings","icon":"⚙️","label":"Settings"},
];

class BottomNav extends StatelessWidget {
  final String screen;
  final void Function(String) go;
  final AppTheme T;
  const BottomNav({super.key,required this.screen,required this.go,required this.T});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:BoxDecoration(color:T.surface,border:Border(top:BorderSide(color:T.border))),
      child:Row(
        children: navItems.map((t){
          final active = screen == t["id"];
          return Expanded(child:GestureDetector(
            onTap:()=>go(t["id"]!),
            behavior: HitTestBehavior.opaque,
            child:Container(
              color:Colors.transparent,
              padding:const EdgeInsets.fromLTRB(0,8,0,4),
              child:Column(
                mainAxisSize:MainAxisSize.min,
                children:[
                  Text(t["icon"]!,style:TextStyle(fontSize:19,color:Colors.white.withOpacity(active?1:0.35))),
                  const SizedBox(height:2),
                  Text(t["label"]!,style:TextStyle(fontSize:9,color:active?T.cyan:T.sub,fontWeight:active?FontWeight.w700:FontWeight.w400)),
                  if(active) Container(margin:const EdgeInsets.only(top:2),width:16,height:2.5,decoration:BoxDecoration(color:T.cyan,borderRadius:BorderRadius.circular(2))),
                ],
              ),
            ),
          ));
        }).toList(),
      ),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 1: SPLASH
// ════════════════════════════════════════════════
class SplashScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const SplashScreen({super.key,required this.go,required this.T});
  @override State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  double opacity = 0;
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync:this,duration:const Duration(milliseconds:900));
    Future.delayed(const Duration(milliseconds:150),()=>setState(()=>opacity=1));
    Future.delayed(const Duration(milliseconds:2800),()=>widget.go("onboard0"));
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds:900),
      child: Container(
        decoration:BoxDecoration(gradient:RadialGradient(
          center:Alignment(0,-0.2),radius:1.4,
          colors:[const Color(0xFF0A2448),T.bg],
        )),
        child: Stack(
          children:[
            Center(child:Column(
              mainAxisSize:MainAxisSize.min,
              children:[
                Container(
                  width:96,height:96,
                  decoration:BoxDecoration(
                    borderRadius:BorderRadius.circular(30),
                    gradient:LinearGradient(colors:[T.cyan,T.blue],begin:Alignment.topLeft,end:Alignment.bottomRight),
                    boxShadow:[BoxShadow(color:T.cyan.withOpacity(0.33),blurRadius:60,spreadRadius:5)],
                  ),
                  child:const Center(child:Text("☁️",style:TextStyle(fontSize:48))),
                ),
                const SizedBox(height:22),
                RichText(text:TextSpan(
                  style:TextStyle(fontSize:34,fontWeight:FontWeight.w900,letterSpacing:-1,color:T.text),
                  children:[const TextSpan(text:"Kid"),TextSpan(text:"Cloud",style:TextStyle(color:T.cyan))],
                )),
                const SizedBox(height:6),
                Text("Smart Child Safety System",style:TextStyle(color:T.sub,fontSize:13,letterSpacing:0.5)),
              ],
            )),
            Positioned(
              bottom:70,left:0,right:0,
              child:Row(
                mainAxisAlignment:MainAxisAlignment.center,
                children:List.generate(3,(i)=>Container(
                  margin:const EdgeInsets.symmetric(horizontal:3.5),
                  width:i==0?26:8,height:8,
                  decoration:BoxDecoration(color:i==0?T.cyan:T.muted,borderRadius:BorderRadius.circular(4)),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 2-4: ONBOARDING
// ════════════════════════════════════════════════
const obData = [
  {"icon":"📡","title":"Real-Time GPS Tracking","desc":"Know exactly where your child is — every second of every day with live GPS updates and location history.","col":0xFF00E5C8},
  {"icon":"🛡️","title":"Safe Zone Alerts","desc":"Draw custom zones around home, school, and more. Get instant alerts the moment your child crosses a boundary.","col":0xFF22D67A},
  {"icon":"⌚","title":"Smart Wristband","desc":"The KidCloud band tracks steps, heart rate, sleep, and sends a one-press SOS signal directly to you.","col":0xFF6366F1},
];

class OnboardScreen extends StatelessWidget {
  final int idx;
  final void Function(String) go;
  final AppTheme T;
  const OnboardScreen({super.key,required this.idx,required this.go,required this.T});

  @override
  Widget build(BuildContext context) {
    final o = obData[idx];
    final col = Color(o["col"] as int);
    return Container(
      decoration:BoxDecoration(gradient:RadialGradient(
        center:const Alignment(0,-0.7),radius:1.2,
        colors:[col.withOpacity(0.1),T.bg],
      )),
      child:Padding(
        padding:const EdgeInsets.fromLTRB(24,24,24,32),
        child:Column(
          children:[
            Align(alignment:Alignment.centerRight,
              child:GestureDetector(onTap:()=>go("login"),
                child:Text("Skip →",style:TextStyle(color:T.sub,fontSize:13)))),
            Expanded(child:Column(
              mainAxisAlignment:MainAxisAlignment.center,
              children:[
                Container(
                  width:140,height:140,
                  decoration:BoxDecoration(
                    color:col.withOpacity(0.08),
                    borderRadius:BorderRadius.circular(44),
                    border:Border.all(color:col.withOpacity(0.27),width:2),
                    boxShadow:[BoxShadow(color:col.withOpacity(0.13),blurRadius:70,spreadRadius:5)],
                  ),
                  child:Center(child:Text(o["icon"] as String,style:const TextStyle(fontSize:66))),
                ),
                const SizedBox(height:34),
                Text(o["title"] as String,textAlign:TextAlign.center,
                  style:TextStyle(color:T.text,fontSize:24,fontWeight:FontWeight.w800,height:1.25)),
                const SizedBox(height:14),
                SizedBox(width:280,child:Text(o["desc"] as String,textAlign:TextAlign.center,
                  style:TextStyle(color:T.sub,fontSize:14,height:1.75))),
              ],
            )),
            Row(
              mainAxisAlignment:MainAxisAlignment.center,
              children:List.generate(3,(i)=>Container(
                margin:const EdgeInsets.symmetric(horizontal:3.5),
                width:i==idx?28:8,height:8,
                decoration:BoxDecoration(color:i==idx?col:T.muted,borderRadius:BorderRadius.circular(4)),
              )),
            ),
            const SizedBox(height:28),
            AppBtn(label:idx<2?"Next →":"Get Started 🚀",onTap:()=>go(idx<2?"onboard${idx+1}":"welcome"),T:T),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 5: WELCOME
// ════════════════════════════════════════════════
class WelcomeScreen extends StatelessWidget {
  final void Function(String) go;
  final AppTheme T;
  const WelcomeScreen({super.key,required this.go,required this.T});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:BoxDecoration(gradient:RadialGradient(
        center:Alignment(0,-1),radius:1.3,
        colors:[const Color(0xFF0A2448),T.bg],
      )),
      child:Padding(
        padding:const EdgeInsets.fromLTRB(24,44,24,36),
        child:Column(
          children:[
            Expanded(child:Column(
              mainAxisAlignment:MainAxisAlignment.center,
              children:[
                const Text("👨‍👧‍👦",style:TextStyle(fontSize:60)),
                const SizedBox(height:18),
                RichText(textAlign:TextAlign.center,text:TextSpan(
                  style:TextStyle(fontSize:28,fontWeight:FontWeight.w900,height:1.2,color:T.text),
                  children:[const TextSpan(text:"Welcome to\n"),TextSpan(text:"KidCloud",style:TextStyle(color:T.cyan))],
                )),
                const SizedBox(height:12),
                Text("Your child's safety, always in\nthe palm of your hand.",
                  textAlign:TextAlign.center,style:TextStyle(color:T.sub,fontSize:14,height:1.8)),
                const SizedBox(height:36),
                Row(
                  mainAxisAlignment:MainAxisAlignment.center,
                  children:[
                    for(final item in [["🔒","Secure"],["📍","Accurate"],["⚡","Real-Time"]])...[
                      Column(children:[
                        Container(
                          width:52,height:52,
                          decoration:BoxDecoration(color:T.cyan.withOpacity(0.08),borderRadius:BorderRadius.circular(16),
                            border:Border.all(color:T.cyan.withOpacity(0.2))),
                          child:Center(child:Text(item[0],style:const TextStyle(fontSize:24))),
                        ),
                        const SizedBox(height:6),
                        Text(item[1],style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600)),
                      ]),
                      if(item[1]!="Real-Time") const SizedBox(width:24),
                    ],
                  ],
                ),
              ],
            )),
            Column(children:[
              AppBtn(label:"Create Account",onTap:()=>go("signup"),T:T),
              const SizedBox(height:10),
              AppBtn(label:"Sign In",onTap:()=>go("login"),variant:BtnVariant.outline,T:T),
            ]),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 6: SIGN UP
// ════════════════════════════════════════════════
class SignupScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const SignupScreen({super.key,required this.go,required this.T});
  @override State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  int step = 1;
  String name="",email="",phone="",pass="",confirm="";

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final str = pass.length;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(20,20,20,32),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Create Account",sub:"Step $step of 2",onBack:()=>step==1?widget.go("welcome"):setState(()=>step=1),T:T),
        Container(height:5,decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(4)),
          child:FractionallySizedBox(widthFactor:step*0.5,
            child:Container(decoration:BoxDecoration(
              borderRadius:BorderRadius.circular(4),
              gradient:LinearGradient(colors:[T.cyan,T.blue]),
            )),
          ),
        ),
        const SizedBox(height:24),
        if(step==1)...[
          AppInput(label:"Full Name",placeholder:"Alex Johnson",icon:"👤",value:name,onChanged:(v)=>setState(()=>name=v),T:T),
          AppInput(label:"Email Address",placeholder:"you@email.com",icon:"✉️",value:email,onChanged:(v)=>setState(()=>email=v),T:T,keyboardType:TextInputType.emailAddress),
          AppInput(label:"Phone Number",placeholder:"+60 1X XXX XXXX",icon:"📱",value:phone,onChanged:(v)=>setState(()=>phone=v),T:T,keyboardType:TextInputType.phone),
          const SizedBox(height:8),
          AppBtn(label:"Continue →",onTap:()=>setState(()=>step=2),T:T),
        ] else ...[
          AppInput(label:"Password",placeholder:"Min 8 characters",icon:"🔒",value:pass,onChanged:(v)=>setState(()=>pass=v),T:T,obscure:true,rightIcon:"👁"),
          AppInput(label:"Confirm Password",placeholder:"Re-enter password",icon:"🔐",value:confirm,onChanged:(v)=>setState(()=>confirm=v),T:T,obscure:true),
          Container(
            decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(12),border:Border.all(color:T.border)),
            padding:const EdgeInsets.all(14),
            margin:const EdgeInsets.only(bottom:14),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                Text("Password strength",style:TextStyle(color:T.sub,fontSize:11)),
                Text(str>=8?"Strong":str>=4?"Medium":"Weak",
                  style:TextStyle(color:str>=8?T.green:str>=4?T.yellow:T.red,fontSize:11,fontWeight:FontWeight.w700)),
              ]),
              const SizedBox(height:6),
              Container(height:4,decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(4)),
                child:FractionallySizedBox(widthFactor:(str/10).clamp(0,1),
                  child:Container(decoration:BoxDecoration(color:str>=8?T.green:str>=4?T.yellow:T.red,borderRadius:BorderRadius.circular(4))),
                ),
              ),
            ]),
          ),
          Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Container(width:16,height:16,margin:const EdgeInsets.only(top:1),
              decoration:BoxDecoration(color:T.cyan.withOpacity(0.12),borderRadius:BorderRadius.circular(4),border:Border.all(color:T.cyan,width:1.5))),
            const SizedBox(width:8),
            Expanded(child:RichText(text:TextSpan(
              style:TextStyle(color:T.sub,fontSize:11,height:1.65),
              children:[const TextSpan(text:"I agree to the "),TextSpan(text:"Terms of Service",style:TextStyle(color:T.cyan)),
                const TextSpan(text:" and "),TextSpan(text:"Privacy Policy",style:TextStyle(color:T.cyan))],
            ))),
          ]),
          const SizedBox(height:18),
          AppBtn(label:"Create Account 🎉",onTap:()=>widget.go("dashboard"),T:T),
        ],
        const SizedBox(height:20),
        Center(child:RichText(text:TextSpan(
          style:TextStyle(color:T.sub,fontSize:12),
          children:[const TextSpan(text:"Already have an account? "),
            WidgetSpan(child:GestureDetector(onTap:()=>widget.go("login"),
              child:Text("Sign In",style:TextStyle(color:T.cyan))))],
        ))),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 7: LOGIN
// ════════════════════════════════════════════════
class LoginScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const LoginScreen({super.key,required this.go,required this.T});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String email="",pass="";

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(20,20,20,32),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Welcome Back 👋",sub:"Sign in to your account",onBack:()=>widget.go("welcome"),T:T),
        Center(child:Container(
          width:72,height:72,margin:const EdgeInsets.symmetric(vertical:8),
          decoration:BoxDecoration(
            borderRadius:BorderRadius.circular(22),
            gradient:LinearGradient(colors:[T.cyan,T.blue],begin:Alignment.topLeft,end:Alignment.bottomRight),
            boxShadow:[BoxShadow(color:T.cyan.withOpacity(0.25),blurRadius:32,offset:const Offset(0,8))],
          ),
          child:const Center(child:Text("☁️",style:TextStyle(fontSize:36))),
        )),
        const SizedBox(height:20),
        AppInput(label:"Email Address",placeholder:"you@email.com",icon:"✉️",value:email,onChanged:(v)=>setState(()=>email=v),T:T,keyboardType:TextInputType.emailAddress),
        AppInput(label:"Password",placeholder:"Your password",icon:"🔒",value:pass,onChanged:(v)=>setState(()=>pass=v),T:T,obscure:true,rightIcon:"👁"),
        Align(alignment:Alignment.centerRight,
          child:Padding(padding:const EdgeInsets.only(bottom:20),
            child:Text("Forgot Password?",style:TextStyle(color:T.cyan,fontSize:12)))),
        AppBtn(label:"Sign In →",onTap:()=>widget.go("dashboard"),T:T),
        Padding(padding:const EdgeInsets.symmetric(vertical:20),
          child:Row(children:[
            Expanded(child:Divider(color:T.border)),
            Padding(padding:const EdgeInsets.symmetric(horizontal:10),child:Text("OR",style:TextStyle(color:T.sub,fontSize:11))),
            Expanded(child:Divider(color:T.border)),
          ]),
        ),
        AppBtn(label:"🔵  Continue with Google",onTap:()=>widget.go("dashboard"),variant:BtnVariant.ghost,T:T),
        const SizedBox(height:20),
        Center(child:RichText(text:TextSpan(
          style:TextStyle(color:T.sub,fontSize:12),
          children:[const TextSpan(text:"No account? "),
            WidgetSpan(child:GestureDetector(onTap:()=>widget.go("signup"),
              child:Text("Create one free",style:TextStyle(color:T.cyan))))],
        ))),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 8: PARENT DASHBOARD
// ════════════════════════════════════════════════
class DashboardScreen extends StatefulWidget {
  final void Function(String) go;
  final void Function(KidData) setChild;
  final List<KidData> children;
  final AppTheme T;
  const DashboardScreen({super.key,required this.go,required this.setChild,required this.children,required this.T});
  @override State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool flash = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds:800),(t)=>setState(()=>flash=!flash));
  }

  @override void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final online = widget.children.where((c)=>c.online).length;
    final children = widget.children;

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
          Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text("Good morning 👋",style:TextStyle(color:T.sub,fontSize:12)),
            Text("Parent Dashboard",style:TextStyle(color:T.text,fontSize:21,fontWeight:FontWeight.w800,letterSpacing:-0.5)),
          ]),
          Stack(children:[
            GestureDetector(onTap:()=>widget.go("notifs"),
              child:Container(padding:const EdgeInsets.all(10),
                decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(13)),
                child:const Text("🔔",style:TextStyle(fontSize:20)))),
            Positioned(top:5,right:5,child:Container(width:9,height:9,
              decoration:BoxDecoration(color:T.red,shape:BoxShape.circle,border:Border.all(color:T.surface,width:2)))),
          ]),
        ]),
        const SizedBox(height:16),
        // SOS Banner
        GestureDetector(
          onTap:()=>widget.go("sos"),
          child:AnimatedContainer(
            duration:const Duration(milliseconds:400),
            margin:const EdgeInsets.only(bottom:14),
            padding:const EdgeInsets.fromLTRB(14,10,14,10),
            decoration:BoxDecoration(
              color:T.red.withOpacity(flash?0.12:0.05),
              borderRadius:BorderRadius.circular(14),
              border:Border.all(color:T.red.withOpacity(flash?1:0.33),width:1.5),
            ),
            child:Row(children:[
              const Text("🚨",style:TextStyle(fontSize:22)),
              const SizedBox(width:10),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text("SOS Alert — Emma",style:TextStyle(color:T.red,fontSize:13,fontWeight:FontWeight.w800)),
                Text("Emergency button pressed · 5 min ago",style:TextStyle(color:T.sub,fontSize:11)),
              ])),
              Text("›",style:TextStyle(color:T.red,fontSize:22)),
            ]),
          ),
        ),
        // Widget grid
        GridView.count(
          crossAxisCount:2,crossAxisSpacing:10,mainAxisSpacing:10,
          childAspectRatio:1.6,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
          children:[
            {"icon":"🟢","label":"Children Online","val":"$online / ${children.length}","col":T.green,"sub":"Active now","action":null},
            {"icon":"🛡️","label":"Safe Zones","val":"3 Active","col":T.blue,"sub":"All clear","action":null},
            {"icon":"🚨","label":"Alerts Today","val":"2 Urgent","col":T.red,"sub":"View all","action":()=>widget.go("notifs")},
            {"icon":"📍","label":"Last SOS","val":"5 min ago","col":T.orange,"sub":"Emma","action":null},
          ].map((w)=>GestureDetector(
            onTap:w["action"] as VoidCallback?,
            child:Container(
              padding:const EdgeInsets.fromLTRB(13,12,13,12),
              decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16)),
              child:Stack(children:[
                Positioned(top:0,right:0,child:Container(width:50,height:50,
                  decoration:BoxDecoration(gradient:RadialGradient(
                    center:Alignment.topRight,radius:1,
                    colors:[(w["col"] as Color).withOpacity(0.09),Colors.transparent],
                  )),
                )),
                Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(w["icon"] as String,style:const TextStyle(fontSize:22)),
                  const SizedBox(height:6),
                  Text(w["val"] as String,style:TextStyle(color:w["col"] as Color,fontSize:16,fontWeight:FontWeight.w800)),
                  Text(w["label"] as String,style:TextStyle(color:T.text,fontSize:11,fontWeight:FontWeight.w600)),
                  Text(w["sub"] as String,style:TextStyle(color:T.sub,fontSize:10)),
                ]),
              ]),
            ),
          )).toList(),
        ),
        const SizedBox(height:14),
        // Children
        Text("MY CHILDREN",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
        const SizedBox(height:10),
        if(children.isEmpty)
          EmptyState(icon:"👶",title:"No Children Added",desc:"Add your first child profile to start tracking.",actionLabel:"+ Add Child",onAction:()=>widget.go("addchild"),T:T)
        else
          ...children.map((k)=>GestureDetector(
            onTap:(){widget.setChild(k);widget.go("tracking");},
            child:Container(
              margin:const EdgeInsets.only(bottom:12),
              padding:const EdgeInsets.all(14),
              decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(18)),
              child:Stack(children:[
                Positioned(top:0,right:0,child:Container(width:100,height:100,
                  decoration:BoxDecoration(gradient:RadialGradient(
                    center:Alignment.topRight,radius:1,
                    colors:[k.color.withOpacity(0.07),Colors.transparent],
                  )),
                )),
                Column(children:[
                  Row(children:[
                    Container(width:52,height:52,
                      decoration:BoxDecoration(color:k.color.withOpacity(0.12),shape:BoxShape.circle,border:Border.all(color:k.color,width:2.5)),
                      child:Center(child:Text(k.avatar,style:const TextStyle(fontSize:26)))),
                    const SizedBox(width:12),
                    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                      RichText(text:TextSpan(
                        style:TextStyle(color:T.text,fontSize:16,fontWeight:FontWeight.w700),
                        children:[TextSpan(text:k.name),TextSpan(text:" · ${k.age}y",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w400))],
                      )),
                      Text("● ${k.status}",style:TextStyle(color:k.color,fontSize:12,fontWeight:FontWeight.w600)),
                      Text("${k.last} · ${k.school}",style:TextStyle(color:T.sub,fontSize:10)),
                    ])),
                    BatteryWidget(pct:k.battery,T:T),
                  ]),
                  const SizedBox(height:12),
                  Row(children:[
                    for(final stat in [[k.steps.toString(),"Steps","👟",T.cyan],[k.battery.toString()+"%","Battery","🔋",T.indigo],[k.device,"Device","⌚",T.sub]])
                      Expanded(child:Container(
                        margin:const EdgeInsets.only(right:8),
                        padding:const EdgeInsets.all(8),
                        decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10)),
                        child:Column(children:[
                          Text(stat[2] as String,style:const TextStyle(fontSize:12)),
                          const SizedBox(height:2),
                          Text(stat[0] as String,style:TextStyle(color:stat[3] as Color,fontSize:12,fontWeight:FontWeight.w800)),
                          Text(stat[1] as String,style:TextStyle(color:T.muted,fontSize:9)),
                        ]),
                      )),
                  ]),
                ]),
              ]),
            ),
          )),
        // Quick Actions
        Text("QUICK ACTIONS",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
        const SizedBox(height:10),
        GridView.count(
          crossAxisCount:2,crossAxisSpacing:9,mainAxisSpacing:9,
          childAspectRatio:2.8,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
          children:[
            ["➕","Add Child","addchild"],["⌚","Connect Device","connectdevice"],
            ["🛡️","Safe Zones","safezone"],["📞","Emergency","emergency"],
            ["🗓️","Route History","route"],["🔔","Notifications","notifpref"],
          ].map((a)=>GestureDetector(
            onTap:()=>widget.go(a[2]),
            child:Container(
              padding:const EdgeInsets.symmetric(horizontal:10,vertical:11),
              decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(14)),
              child:Row(children:[
                Container(width:36,height:36,
                  decoration:BoxDecoration(color:T.cyan.withOpacity(0.07),borderRadius:BorderRadius.circular(10)),
                  child:Center(child:Text(a[0],style:const TextStyle(fontSize:18)))),
                const SizedBox(width:10),
                Expanded(child:Text(a[1],style:TextStyle(color:T.text,fontSize:12,fontWeight:FontWeight.w600))),
              ]),
            ),
          )).toList(),
        ),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 9: ADD CHILD
// ════════════════════════════════════════════════
class AddChildScreen extends StatefulWidget {
  final void Function(String) go;
  final void Function(KidData) onAdd;
  final AppTheme T;
  const AddChildScreen({super.key,required this.go,required this.onAdd,required this.T});
  @override State<AddChildScreen> createState() => _AddChildScreenState();
}

class _AddChildScreenState extends State<AddChildScreen> {
  int step=1;
  String avatar="👧",color="";
  Color selectedColor=const Color(0xFF00E5C8);
  String name="",age="",gender="Girl",dob="",school="",deviceId="",parentContact="",emergContact="",notes="";
  bool photoTaken=false;

  final avs=["👧","👦","🧒","👶","🧑"];
  final cols=[const Color(0xFF00E5C8),const Color(0xFF2B7EFF),const Color(0xFF6366F1),const Color(0xFFFF6EB4),const Color(0xFF22D67A),const Color(0xFFFF7D3E)];

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Add Child Profile",sub:"Step $step of 3",onBack:()=>step==1?widget.go("dashboard"):setState(()=>step--),T:T),
        // Progress steps
        Row(
          children:["Profile","Details","Contacts"].asMap().entries.map((e){
            final i=e.key; final s=e.value;
            return Expanded(child:Column(children:[
              Row(children:[
                if(i>0) Expanded(child:Container(height:2.5,color:i<=step-1?T.cyan:T.border)),
                Container(width:28,height:28,
                  decoration:BoxDecoration(
                    shape:BoxShape.circle,
                    color:i<step?T.cyan:i==step-1?T.cyan:T.card2,
                    border:Border.all(color:i<step||i==step-1?T.cyan:T.border,width:2),
                  ),
                  child:Center(child:Text(i<step-1?"✓":"${i+1}",style:TextStyle(color:i<step||i==step-1?Colors.black:T.sub,fontSize:11,fontWeight:FontWeight.w700))),
                ),
                if(i<2) Expanded(child:Container(height:2.5,color:i<step-1?T.cyan:T.border)),
              ]),
              const SizedBox(height:4),
              Text(s,style:TextStyle(color:i==step-1?T.cyan:T.sub,fontSize:9,fontWeight:i==step-1?FontWeight.w700:FontWeight.w400)),
            ]));
          }).toList(),
        ),
        const SizedBox(height:20),

        if(step==1)...[
          Center(child:Column(children:[
            GestureDetector(
              onTap:()=>setState(()=>photoTaken=!photoTaken),
              child:Stack(children:[
                Container(width:88,height:88,
                  decoration:BoxDecoration(
                    color:photoTaken?selectedColor.withOpacity(0.18):T.card2,
                    shape:BoxShape.circle,
                    border:Border.all(color:selectedColor,width:3,style:photoTaken?BorderStyle.solid:BorderStyle.solid),
                  ),
                  child:Center(child:Text(photoTaken?avatar:"📷",style:TextStyle(fontSize:photoTaken?44:28))),
                ),
                Positioned(bottom:2,right:2,
                  child:Container(width:22,height:22,
                    decoration:BoxDecoration(color:T.cyan,shape:BoxShape.circle),
                    child:const Center(child:Text("+",style:TextStyle(color:Colors.black,fontSize:14,fontWeight:FontWeight.w700))),
                  )),
              ]),
            ),
            const SizedBox(height:10),
            Text(photoTaken?"Tap to change photo":"Tap to add photo",style:TextStyle(color:T.sub,fontSize:11)),
            const SizedBox(height:12),
            Row(mainAxisAlignment:MainAxisAlignment.center,children:avs.map((a)=>GestureDetector(
              onTap:(){setState((){avatar=a;photoTaken=true;});},
              child:Container(width:42,height:42,margin:const EdgeInsets.symmetric(horizontal:5),
                decoration:BoxDecoration(color:avatar==a?selectedColor.withOpacity(0.17):T.card2,shape:BoxShape.circle,border:Border.all(color:avatar==a?selectedColor:T.border,width:2)),
                child:Center(child:Text(a,style:const TextStyle(fontSize:22)))),
            )).toList()),
            const SizedBox(height:8),
            Row(mainAxisAlignment:MainAxisAlignment.center,children:cols.map((c)=>GestureDetector(
              onTap:()=>setState(()=>selectedColor=c),
              child:Container(width:26,height:26,margin:const EdgeInsets.symmetric(horizontal:4),
                decoration:BoxDecoration(color:c,shape:BoxShape.circle,
                  border:Border.all(color:selectedColor==c?Colors.white:Colors.transparent,width:3))),
            )).toList()),
            const SizedBox(height:12),
          ])),
          AppInput(label:"Child's Full Name *",placeholder:"e.g. Emma Johnson",icon:"👤",value:name,onChanged:(v)=>setState(()=>name=v),T:T),
          Text("GENDER",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:5),
          Row(children:["Girl","Boy","Other"].map((g)=>Expanded(child:GestureDetector(
            onTap:()=>setState(()=>gender=g),
            child:Container(
              margin:const EdgeInsets.only(right:8),
              padding:const EdgeInsets.symmetric(vertical:10),
              decoration:BoxDecoration(color:gender==g?T.cyan.withOpacity(0.09):T.card2,borderRadius:BorderRadius.circular(10),border:Border.all(color:gender==g?T.cyan:T.border,width:1.5)),
              child:Center(child:Text(g,style:TextStyle(color:gender==g?T.cyan:T.sub,fontSize:13,fontWeight:gender==g?FontWeight.w700:FontWeight.w400))),
            ),
          ))).toList()),
          const SizedBox(height:14),
          AppBtn(label:"Continue →",onTap:()=>setState(()=>step=2),T:T),
        ],

        if(step==2)...[
          AppInput(label:"Date of Birth *",placeholder:"DD / MM / YYYY",icon:"🎂",value:dob,onChanged:(v)=>setState(()=>dob=v),T:T),
          AppInput(label:"Age *",placeholder:"e.g. 9",icon:"🔢",value:age,onChanged:(v)=>setState(()=>age=v),T:T,keyboardType:TextInputType.number),
          AppInput(label:"School / Institution *",placeholder:"e.g. SK Damansara Utama",icon:"🏫",value:school,onChanged:(v)=>setState(()=>school=v),T:T),
          AppInput(label:"Device ID / Tracker ID",placeholder:"e.g. KC-A2F3 (from wristband)",icon:"⌚",value:deviceId,onChanged:(v)=>setState(()=>deviceId=v),T:T),
          Text("MEDICAL NOTES (OPTIONAL)",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:5),
          Container(
            decoration:BoxDecoration(color:T.card2,border:Border.all(color:T.border,width:1.5),borderRadius:BorderRadius.circular(12)),
            child:TextField(
              onChanged:(v)=>setState(()=>notes=v),
              maxLines:3,
              style:TextStyle(color:T.text,fontSize:13),
              decoration:InputDecoration(hintText:"Allergies, conditions, special needs...",hintStyle:TextStyle(color:T.muted),contentPadding:const EdgeInsets.all(14),border:InputBorder.none),
            ),
          ),
          const SizedBox(height:14),
          AppBtn(label:"Continue →",onTap:()=>setState(()=>step=3),T:T),
        ],

        if(step==3)...[
          Container(
            margin:const EdgeInsets.only(bottom:16),
            padding:const EdgeInsets.fromLTRB(14,10,14,10),
            decoration:BoxDecoration(color:T.blue.withOpacity(0.08),borderRadius:BorderRadius.circular(12),border:Border.all(color:T.blue.withOpacity(0.25))),
            child:Row(children:[
              const Text("ℹ️",style:TextStyle(fontSize:18)),
              const SizedBox(width:10),
              Expanded(child:Text("These contacts will receive SOS alerts and location updates for this child.",style:TextStyle(color:T.sub,fontSize:12,height:1.6))),
            ]),
          ),
          AppInput(label:"Parent Contact Number *",placeholder:"+60 12-345 6789",icon:"📱",value:parentContact,onChanged:(v)=>setState(()=>parentContact=v),T:T,keyboardType:TextInputType.phone),
          Text("RELATIONSHIP TO CHILD",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:5),
          Row(children:["Father","Mother","Guardian"].map((r)=>Expanded(child:Container(
            margin:const EdgeInsets.only(right:8),
            padding:const EdgeInsets.symmetric(vertical:9),
            decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10),border:Border.all(color:T.border)),
            child:Center(child:Text(r,style:TextStyle(color:T.sub,fontSize:12))),
          ))).toList()),
          const SizedBox(height:14),
          AppInput(label:"Emergency Contact Number *",placeholder:"+60 11-234 5678",icon:"🚨",value:emergContact,onChanged:(v)=>setState(()=>emergContact=v),T:T,keyboardType:TextInputType.phone),
          Text("EMERGENCY RELATIONSHIP",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:5),
          Row(children:["Doctor","Relative","Neighbour"].map((r)=>Expanded(child:Container(
            margin:const EdgeInsets.only(right:8),
            padding:const EdgeInsets.symmetric(vertical:9),
            decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10),border:Border.all(color:T.border)),
            child:Center(child:Text(r,style:TextStyle(color:T.sub,fontSize:12))),
          ))).toList()),
          const SizedBox(height:14),
          Container(
            padding:const EdgeInsets.all(14),
            decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(14),border:Border.all(color:T.border)),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text("SUMMARY",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
              const SizedBox(height:8),
              ...[["👤","Name",name.isEmpty?"—":name],["🔢","Age",age.isEmpty?"—":age],["🏫","School",school.isEmpty?"—":school],["⌚","Device",deviceId.isEmpty?"Not linked":deviceId]].map((r)=>Padding(
                padding:const EdgeInsets.only(bottom:5),
                child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                  Text("${r[0]} ${r[1]}",style:TextStyle(color:T.sub,fontSize:12)),
                  Text(r[2],style:TextStyle(color:T.text,fontSize:12,fontWeight:FontWeight.w600)),
                ]),
              )),
            ]),
          ),
          const SizedBox(height:16),
          AppBtn(label:"✅ Save & View on Map →",onTap:(){
            widget.onAdd(KidData(
              id:DateTime.now().millisecondsSinceEpoch,
              name:name.isEmpty?"New Child":name,
              age:int.tryParse(age)??8,
              avatar:avatar,color:selectedColor,battery:100,steps:0,
              status:"At Home",last:"Just added",
              school:school.isEmpty?"—":school,
              device:deviceId.isEmpty?"—":deviceId,
              online:false,
            ));
            widget.go("tracking");
          },T:T),
          const SizedBox(height:8),
          AppBtn(label:"← Back to Dashboard",onTap:()=>widget.go("dashboard"),variant:BtnVariant.ghost,T:T),
        ],
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 10: TRACKING
// ════════════════════════════════════════════════
class TrackingScreen extends StatelessWidget {
  final KidData? child;
  final void Function(String) go;
  final AppTheme T;
  const TrackingScreen({super.key,this.child,required this.go,required this.T});

  @override
  Widget build(BuildContext context) {
    final c = child ?? kidsData[0];
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Live Tracking",sub:"Real-time GPS · Updated just now",onBack:()=>go("dashboard"),T:T,
          rightEl:Pill(color:c.color,label:"${c.avatar} ${c.name}")),
        MapWidget(height:200,showRoute:true,showZones:true,T:T),
        const SizedBox(height:12),
        // Child switcher
        Row(children:kidsData.map((k)=>Expanded(child:Container(
          margin:const EdgeInsets.only(right:8),
          padding:const EdgeInsets.fromLTRB(10,8,10,8),
          decoration:BoxDecoration(
            color:k.id==c.id?k.color.withOpacity(0.09):T.card,
            borderRadius:BorderRadius.circular(12),
            border:Border.all(color:k.id==c.id?k.color:T.border,width:2),
          ),
          child:Row(children:[
            Text(k.avatar,style:const TextStyle(fontSize:18)),
            const SizedBox(width:8),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(k.name,style:TextStyle(color:T.text,fontSize:12,fontWeight:FontWeight.w700)),
              Text("● ${k.status}",style:TextStyle(color:k.color,fontSize:10)),
            ])),
          ]),
        ))).toList()),
        const SizedBox(height:12),
        Container(
          padding:const EdgeInsets.all(14),
          decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(16),border:Border.all(color:T.border)),
          child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
              Text("${c.avatar} ${c.name}'s Location",style:TextStyle(color:T.text,fontSize:14,fontWeight:FontWeight.w700)),
              Pill(color:T.green,label:"● LIVE"),
            ]),
            const SizedBox(height:10),
            GridView.count(
              crossAxisCount:2,crossAxisSpacing:8,mainAxisSpacing:8,childAspectRatio:2.5,
              shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
              children:[
                ["Zone",c.status,T.green],["Speed","0.0 km/h",T.blue],
                ["Lat","3.139°N",T.cyan],["Lng","101.686°E",T.cyan],
              ].map((d)=>Container(
                padding:const EdgeInsets.fromLTRB(10,8,10,8),
                decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10)),
                child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(d[0] as String,style:TextStyle(color:T.sub,fontSize:10)),
                  Text(d[1] as String,style:TextStyle(color:d[2] as Color,fontSize:12,fontWeight:FontWeight.w700)),
                ]),
              )).toList(),
            ),
            const SizedBox(height:10),
            Row(children:[
              Expanded(child:AppBtn(label:"📍 Navigate",T:T)),
              const SizedBox(width:8),
              Expanded(child:AppBtn(label:"🗓 History",onTap:()=>go("route"),variant:BtnVariant.ghost,T:T)),
            ]),
          ]),
        ),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 11: SAFE ZONE
// ════════════════════════════════════════════════
class _ZoneData {
  final int id;
  final String name, icon, start, end;
  final int radius;
  final Color color;
  bool active;
  _ZoneData({required this.id,required this.name,required this.icon,required this.start,required this.end,required this.radius,required this.color,required this.active});
}

class SafeZoneScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const SafeZoneScreen({super.key,required this.go,required this.T});
  @override State<SafeZoneScreen> createState() => _SafeZoneScreenState();
}

class _SafeZoneScreenState extends State<SafeZoneScreen> {
  late List<_ZoneData> zones;
  String mode="list";
  String zname="",start="",end="";
  double radius=150;
  String preset="Home";
  final presets=["Home","School","Tuition","Playground","Mall","Other"];
  final radii=[100.0,250.0,500.0,1000.0];

  @override
  void initState() {
    super.initState();
    zones=[
      _ZoneData(id:1,name:"Home",icon:"🏠",start:"No.12 Jalan Damai",end:"Home compound",radius:150,color:widget.T.green,active:true),
      _ZoneData(id:2,name:"School",icon:"🏫",start:"Home",end:"SK Damansara",radius:200,color:widget.T.blue,active:true),
      _ZoneData(id:3,name:"Tuition",icon:"📚",start:"Home",end:"Pusat Tuition",radius:100,color:widget.T.indigo,active:false),
    ];
  }

  String _presetIcon(String p) {
    switch(p) {
      case "Home": return "🏠"; case "School": return "🏫"; case "Tuition": return "📚";
      case "Playground": return "🛝"; case "Mall": return "🛒"; default: return "📍";
    }
  }

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(
          title:"Safe Zones",
          sub:mode=="list"?"Geofence management":"Create new zone",
          onBack:()=>mode=="list"?widget.go("dashboard"):setState(()=>mode="list"),
          T:T,
          rightEl:mode=="list"?GestureDetector(
            onTap:()=>setState(()=>mode="create"),
            child:Container(padding:const EdgeInsets.fromLTRB(13,6,13,6),
              decoration:BoxDecoration(color:T.cyan.withOpacity(0.09),borderRadius:BorderRadius.circular(10),border:Border.all(color:T.cyan)),
              child:Text("+ Create",style:TextStyle(color:T.cyan,fontSize:12,fontWeight:FontWeight.w700))),
          ):null,
        ),
        if(mode=="list")...[
          MapWidget(height:145,showZones:true,T:T),
          Padding(padding:const EdgeInsets.symmetric(vertical:14),
            child:Text("ZONES (${zones.length})",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1))),
          if(zones.isEmpty)
            EmptyState(icon:"🛡️",title:"No Safe Zones",desc:"Create your first safe zone to protect your children.",actionLabel:"Create Zone",onAction:()=>setState(()=>mode="create"),T:T)
          else
            ...zones.map((z)=>Container(
              margin:const EdgeInsets.only(bottom:10),
              padding:const EdgeInsets.all(14),
              decoration:BoxDecoration(
                color:T.card,borderRadius:BorderRadius.circular(16),
                border:Border.all(color:z.active?z.color.withOpacity(0.33):T.border,width:1.5),
              ),
              child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Row(children:[
                  Container(width:44,height:44,
                    decoration:BoxDecoration(color:z.color.withOpacity(0.09),borderRadius:BorderRadius.circular(12)),
                    child:Center(child:Text(z.icon,style:const TextStyle(fontSize:22)))),
                  const SizedBox(width:12),
                  Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                    Text(z.name,style:TextStyle(color:T.text,fontSize:14,fontWeight:FontWeight.w700)),
                    Text("Radius: ${z.radius}m · ${z.active?"Active":"Inactive"}",style:TextStyle(color:T.sub,fontSize:11)),
                  ])),
                  AppToggle(on:z.active,onToggle:()=>setState(()=>z.active=!z.active),color:z.color,T:T),
                ]),
                if(z.active)...[
                  const SizedBox(height:10),
                  Row(children:[
                    Expanded(child:Container(padding:const EdgeInsets.fromLTRB(10,8,10,8),
                      decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10)),
                      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                        Text("🟢 Start Point",style:TextStyle(color:T.sub,fontSize:9)),
                        const SizedBox(height:2),
                        Text(z.start,style:TextStyle(color:T.text,fontSize:11,fontWeight:FontWeight.w600)),
                      ]))),
                    const SizedBox(width:8),
                    Expanded(child:Container(padding:const EdgeInsets.fromLTRB(10,8,10,8),
                      decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10)),
                      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                        Text("📍 End / Destination",style:TextStyle(color:T.sub,fontSize:9)),
                        const SizedBox(height:2),
                        Text(z.end,style:TextStyle(color:T.text,fontSize:11,fontWeight:FontWeight.w600)),
                      ]))),
                  ]),
                ],
              ]),
            )),
        ] else ...[
          MapWidget(height:160,showPin:true,selectedRadius:radius,T:T),
          const SizedBox(height:10),
          Container(
            padding:const EdgeInsets.fromLTRB(14,9,14,9),
            margin:const EdgeInsets.only(bottom:14),
            decoration:BoxDecoration(color:T.orange.withOpacity(0.07),borderRadius:BorderRadius.circular(12),border:Border.all(color:T.orange.withOpacity(0.25))),
            child:Row(children:[const Text("📌"),const SizedBox(width:8),Expanded(child:Text("Tap on the map above to drop a pin, or enter an address below.",style:TextStyle(color:T.sub,fontSize:11)))]),
          ),
          Text("ZONE TYPE",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:8),
          Wrap(spacing:6,runSpacing:6,children:presets.map((p)=>GestureDetector(
            onTap:()=>setState(()=>preset=p),
            child:Container(
              padding:const EdgeInsets.symmetric(horizontal:14,vertical:6),
              decoration:BoxDecoration(color:preset==p?T.cyan.withOpacity(0.09):T.card2,borderRadius:BorderRadius.circular(20),border:Border.all(color:preset==p?T.cyan:T.border,width:1.5)),
              child:Text("${_presetIcon(p)} $p",style:TextStyle(color:preset==p?T.cyan:T.sub,fontSize:12,fontWeight:preset==p?FontWeight.w700:FontWeight.w400)),
            ),
          )).toList()),
          const SizedBox(height:14),
          AppInput(label:"Zone Name *",placeholder:"e.g. Emma's School",icon:"🏷️",value:zname,onChanged:(v)=>setState(()=>zname=v),T:T),
          AppInput(label:"Starting Point *",placeholder:"e.g. Home address / current location",icon:"🟢",value:start,onChanged:(v)=>setState(()=>start=v),T:T),
          AppInput(label:"Destination / End Point *",placeholder:"e.g. SK Damansara Utama",icon:"📍",value:end,onChanged:(v)=>setState(()=>end=v),T:T),
          Text("ALERT RADIUS",style:TextStyle(color:T.sub,fontSize:11,fontWeight:FontWeight.w600,letterSpacing:0.5)),
          const SizedBox(height:8),
          Row(children:radii.map((r)=>Expanded(child:GestureDetector(
            onTap:()=>setState(()=>radius=r),
            child:Container(
              margin:const EdgeInsets.only(right:7),
              padding:const EdgeInsets.symmetric(vertical:10),
              decoration:BoxDecoration(color:radius==r?T.cyan.withOpacity(0.09):T.card2,borderRadius:BorderRadius.circular(10),border:Border.all(color:radius==r?T.cyan:T.border,width:1.5)),
              child:Center(child:Text(r>=1000?"${(r/1000).toStringAsFixed(0)}km":"${r.toInt()}m",style:TextStyle(color:radius==r?T.cyan:T.sub,fontSize:12,fontWeight:radius==r?FontWeight.w700:FontWeight.w400))),
            ),
          ))).toList()),
          const SizedBox(height:6),
          Center(child:RichText(text:TextSpan(
            style:TextStyle(color:T.sub,fontSize:11),
            children:[const TextSpan(text:"Alert when child exits a "),TextSpan(text:radius>=1000?"${(radius/1000).toStringAsFixed(0)}km":"${radius.toInt()}m",style:TextStyle(color:T.cyan,fontWeight:FontWeight.w700)),const TextSpan(text:" radius")],
          ))),
          const SizedBox(height:16),
          AppBtn(label:"🛡️ Save Safe Zone",onTap:(){
            setState((){
              zones.add(_ZoneData(id:DateTime.now().millisecondsSinceEpoch,name:zname.isEmpty?preset:zname,icon:_presetIcon(preset),start:start,end:end,radius:radius.toInt(),color:T.cyan,active:true));
              mode="list";
            });
          },T:T),
          const SizedBox(height:16),
        ],
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 12: EMERGENCY SOS
// ════════════════════════════════════════════════
class SOSScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const SOSScreen({super.key,required this.go,required this.T});
  @override State<SOSScreen> createState() => _SOSScreenState();
}

class _SOSScreenState extends State<SOSScreen> {
  bool pressed=false,flash=false,sent=false;
  Timer? _flashTimer;

  @override
  void initState() {
    super.initState();
    _flashTimer = Timer.periodic(const Duration(milliseconds:650),(t)=>setState(()=>flash=!flash));
  }

  @override void dispose() { _flashTimer?.cancel(); super.dispose(); }

  void handleSOS() {
    setState(()=>pressed=true);
    Future.delayed(const Duration(milliseconds:1800),()=>setState(()=>sent=true));
  }

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"🚨 Emergency SOS",onBack:()=>widget.go("dashboard"),T:T),
        AnimatedContainer(
          duration:const Duration(milliseconds:400),
          width:double.infinity,
          padding:const EdgeInsets.all(20),
          margin:const EdgeInsets.only(bottom:14),
          decoration:BoxDecoration(
            color:T.red.withOpacity(flash?0.13:0.05),
            borderRadius:BorderRadius.circular(18),
            border:Border.all(color:T.red,width:2),
          ),
          child:Column(children:[
            const Text("🆘",style:TextStyle(fontSize:52)),
            const SizedBox(height:8),
            Text("EMERGENCY SOS ACTIVE",style:TextStyle(color:T.red,fontSize:20,fontWeight:FontWeight.w900)),
            const SizedBox(height:4),
            Text("Emma pressed SOS · 5 min ago",style:TextStyle(color:T.text,fontSize:14,fontWeight:FontWeight.w700)),
            const SizedBox(height:10),
            Row(mainAxisAlignment:MainAxisAlignment.center,children:[
              Pill(color:T.red,label:"Battery: 78%"),
              const SizedBox(width:8),
              Pill(color:T.orange,label:"GPS: Strong"),
            ]),
          ]),
        ),
        MapWidget(height:130,T:T),
        Padding(
          padding:const EdgeInsets.symmetric(vertical:8),
          child:Text("📍 Near School Zone · 3.139°N, 101.686°E · Moving slow",
            textAlign:TextAlign.center,style:TextStyle(color:T.text,fontSize:12,fontWeight:FontWeight.w600)),
        ),
        if(!sent)...[
          Center(child:Column(children:[
            GestureDetector(
              onTap:handleSOS,
              child:AnimatedContainer(
                duration:const Duration(milliseconds:300),
                width:140,height:140,
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:pressed?T.red.withOpacity(0.18):null,
                  gradient:pressed?null:LinearGradient(colors:[T.red,const Color(0xFFB01838)],begin:Alignment.topLeft,end:Alignment.bottomRight),
                  border:Border.all(color:T.red,width:4),
                  boxShadow:[BoxShadow(color:T.red.withOpacity(flash?0.53:0.27),blurRadius:flash?60:30,spreadRadius:5)],
                ),
                child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
                  const Text("🆘",style:TextStyle(fontSize:36)),
                  const SizedBox(height:4),
                  Text(pressed?"SENDING…":"SEND SOS",style:const TextStyle(color:Colors.white,fontSize:13,fontWeight:FontWeight.w900,letterSpacing:0.5)),
                ]),
              ),
            ),
            const SizedBox(height:10),
            Text("Press to send emergency alert\nto all contacts + authorities",textAlign:TextAlign.center,style:TextStyle(color:T.sub,fontSize:11)),
          ])),
        ] else
          Container(
            padding:const EdgeInsets.all(16),
            margin:const EdgeInsets.only(bottom:14),
            decoration:BoxDecoration(color:T.green.withOpacity(0.08),borderRadius:BorderRadius.circular(16),border:Border.all(color:T.green,width:1.5)),
            child:Column(children:[
              const Text("✅",style:TextStyle(fontSize:36)),
              const SizedBox(height:8),
              Text("Alert Sent Successfully!",style:TextStyle(color:T.green,fontSize:16,fontWeight:FontWeight.w800)),
              const SizedBox(height:4),
              Text("2 contacts notified · Location shared · Saved in history",style:TextStyle(color:T.sub,fontSize:12)),
            ]),
          ),
        const SizedBox(height:16),
        Column(children:[
          AppBtn(label:"📞 Call Emma's Device",variant:BtnVariant.danger,T:T),
          const SizedBox(height:9),
          AppBtn(label:"📍 Navigate to Location",onTap:()=>widget.go("tracking"),T:T),
          const SizedBox(height:9),
          AppBtn(label:"📲 Share Live Location with Contacts",variant:BtnVariant.ghost,T:T),
          const SizedBox(height:9),
          AppBtn(label:"🚓 Contact Emergency Services (999)",variant:BtnVariant.ghost,T:T),
        ]),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 13: NOTIFICATIONS
// ════════════════════════════════════════════════
class NotifsScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const NotifsScreen({super.key,required this.go,required this.T});
  @override State<NotifsScreen> createState() => _NotifsScreenState();
}

class _NotifsScreenState extends State<NotifsScreen> {
  String filter="All";

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final notifs = [
      {"icon":"🚨","title":"SOS Alert!","desc":"Emma pressed the SOS button · Near School","time":"5m ago","urgent":true,"color":T.red,"child":"Emma"},
      {"icon":"📍","title":"Left Safe Zone","desc":"Leo left the School safe zone","time":"12m ago","urgent":true,"color":T.orange,"child":"Leo"},
      {"icon":"✅","title":"Emma arrived at School","desc":"Emma entered School safe zone","time":"1h ago","urgent":false,"color":T.green,"child":"Emma"},
      {"icon":"⚠️","title":"Unusual Route","desc":"Liam taking an unexpected route home","time":"2h ago","urgent":true,"color":T.yellow,"child":"Liam"},
      {"icon":"🔋","title":"Low Battery (18%)","desc":"Emma's band battery is critical","time":"3h ago","urgent":false,"color":T.yellow,"child":"Emma"},
      {"icon":"🏃","title":"Activity Goal!","desc":"Liam hit 5,000 steps today 🎉","time":"5h ago","urgent":false,"color":T.indigo,"child":"Liam"},
      {"icon":"⌚","title":"Band Reconnected","desc":"Emma's band is back online","time":"6h ago","urgent":false,"color":T.cyan,"child":"Emma"},
      {"icon":"📊","title":"Weekly Summary","desc":"View this week's activity & location report","time":"1d ago","urgent":false,"color":T.blue,"child":"All"},
    ];
    final cats=["All","Urgent","Emma","Liam"];
    final filtered=filter=="All"?notifs:filter=="Urgent"?notifs.where((n)=>n["urgent"]==true).toList():notifs.where((n)=>n["child"]==filter).toList();

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
          Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text("Notifications",style:TextStyle(color:T.text,fontSize:19,fontWeight:FontWeight.w800)),
            Text("${notifs.where((n)=>n["urgent"]==true).length} urgent · Today",style:TextStyle(color:T.sub,fontSize:11)),
          ]),
          Row(children:[
            GestureDetector(onTap:()=>widget.go("alerthistory"),
              child:Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:6),
                decoration:BoxDecoration(color:T.blue.withOpacity(0.09),borderRadius:BorderRadius.circular(10),border:Border.all(color:T.blue)),
                child:Text("📋 History",style:TextStyle(color:T.blue,fontSize:11,fontWeight:FontWeight.w700)))),
            const SizedBox(width:6),
            Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),
              decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10)),
              child:Text("Clear all",style:TextStyle(color:T.sub,fontSize:12))),
          ]),
        ]),
        const SizedBox(height:14),
        SingleChildScrollView(
          scrollDirection:Axis.horizontal,
          child:Row(children:cats.map((c)=>GestureDetector(
            onTap:()=>setState(()=>filter=c),
            child:Container(
              margin:const EdgeInsets.only(right:7),
              padding:const EdgeInsets.symmetric(horizontal:15,vertical:6),
              decoration:BoxDecoration(color:filter==c?T.cyan:T.card2,borderRadius:BorderRadius.circular(20),border:Border.all(color:filter==c?T.cyan:T.border)),
              child:Text(c,style:TextStyle(color:filter==c?Colors.black:T.sub,fontSize:12,fontWeight:filter==c?FontWeight.w700:FontWeight.w400)),
            ),
          )).toList()),
        ),
        const SizedBox(height:14),
        if(filtered.isEmpty)
          EmptyState(icon:"🔔",title:"No Notifications",desc:"You're all caught up! Alerts will appear here.",T:T)
        else
          ...filtered.map((n)=>GestureDetector(
            onTap:(){if(n["urgent"]==true)widget.go("sos");},
            child:Container(
              margin:const EdgeInsets.only(bottom:8),
              padding:const EdgeInsets.fromLTRB(14,12,14,12),
              decoration:BoxDecoration(
                color:T.card,borderRadius:BorderRadius.circular(14),
                border:Border.all(color:n["urgent"]==true?(n["color"] as Color).withOpacity(0.33):T.border),
              ),
              child:Row(children:[
                Container(width:42,height:42,decoration:BoxDecoration(color:(n["color"] as Color).withOpacity(0.09),borderRadius:BorderRadius.circular(12)),
                  child:Center(child:Text(n["icon"] as String,style:const TextStyle(fontSize:20)))),
                const SizedBox(width:12),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(n["title"] as String,style:TextStyle(color:n["urgent"]==true?n["color"] as Color:T.text,fontSize:13,fontWeight:FontWeight.w700)),
                  const SizedBox(height:2),
                  Text(n["desc"] as String,style:TextStyle(color:T.sub,fontSize:11)),
                ])),
                Column(crossAxisAlignment:CrossAxisAlignment.end,children:[
                  Text(n["time"] as String,style:TextStyle(color:T.muted,fontSize:10)),
                  if(n["urgent"]==true)...[const SizedBox(height:4),Container(width:8,height:8,decoration:BoxDecoration(color:n["color"] as Color,shape:BoxShape.circle))],
                ]),
              ]),
            ),
          )),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 14: ROUTE HISTORY
// ════════════════════════════════════════════════
class RouteScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const RouteScreen({super.key,required this.go,required this.T});
  @override State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {
  String dateFilter="Today";

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final timeline = [
      {"time":"08:15 AM","place":"Left Home","icon":"🏠","color":T.green,"dist":"—","dur":"—"},
      {"time":"08:42 AM","place":"Arrived School","icon":"🏫","color":T.blue,"dist":"3.2km","dur":"27min"},
      {"time":"12:30 PM","place":"School Cafe","icon":"🍽️","color":T.orange,"dist":"0.1km","dur":"2min"},
      {"time":"03:10 PM","place":"Left School","icon":"🚶","color":T.yellow,"dist":"—","dur":"—"},
      {"time":"03:45 PM","place":"Arrived Home","icon":"🏠","color":T.green,"dist":"3.2km","dur":"35min"},
    ];

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Route History",sub:"Emma · Location trail",onBack:()=>widget.go("dashboard"),T:T),
        SingleChildScrollView(
          scrollDirection:Axis.horizontal,
          child:Row(children:["Today","Yesterday","This Week","Last Week"].map((d)=>GestureDetector(
            onTap:()=>setState(()=>dateFilter=d),
            child:Container(margin:const EdgeInsets.only(right:7),padding:const EdgeInsets.symmetric(horizontal:15,vertical:6),
              decoration:BoxDecoration(color:dateFilter==d?T.cyan:T.card2,borderRadius:BorderRadius.circular(20),border:Border.all(color:dateFilter==d?T.cyan:T.border)),
              child:Text(d,style:TextStyle(color:dateFilter==d?Colors.black:T.sub,fontSize:12,fontWeight:dateFilter==d?FontWeight.w700:FontWeight.w400))),
          )).toList()),
        ),
        const SizedBox(height:14),
        MapWidget(height:160,showRoute:true,showZones:true,T:T),
        const SizedBox(height:12),
        GridView.count(
          crossAxisCount:3,crossAxisSpacing:8,mainAxisSpacing:8,childAspectRatio:1.5,
          shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
          children:[
            ["📍","5 stops","Locations"],["⏱️","7h 30m","Out of Home"],["📏","6.5 km","Total Distance"],
          ].map((s)=>Container(
            padding:const EdgeInsets.all(10),
            decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(12)),
            child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
              Text(s[0],style:const TextStyle(fontSize:18)),
              const SizedBox(height:3),
              Text(s[1],style:TextStyle(color:T.cyan,fontSize:14,fontWeight:FontWeight.w800)),
              Text(s[2],style:TextStyle(color:T.sub,fontSize:9)),
            ]),
          )).toList(),
        ),
        const SizedBox(height:16),
        Text("TIMELINE",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
        const SizedBox(height:10),
        ...timeline.asMap().entries.map((e){
          final i=e.key; final r=e.value;
          return Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Column(children:[
              Container(width:36,height:36,
                decoration:BoxDecoration(color:(r["color"] as Color).withOpacity(0.12),shape:BoxShape.circle,border:Border.all(color:r["color"] as Color,width:2)),
                child:Center(child:Text(r["icon"] as String,style:const TextStyle(fontSize:16)))),
              if(i<timeline.length-1) Container(width:2,height:30,color:T.border,margin:const EdgeInsets.only(top:4)),
            ]),
            const SizedBox(width:12),
            Expanded(child:Padding(
              padding:const EdgeInsets.only(bottom:8),
              child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                  Text(r["place"] as String,style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w700)),
                  Text(r["time"] as String,style:TextStyle(color:T.sub,fontSize:10)),
                ]),
                if(r["dist"]!="—")...[
                  const SizedBox(height:4),
                  Row(children:[
                    Pill(color:T.blue,label:"📏 ${r["dist"]}"),
                    const SizedBox(width:10),
                    Pill(color:T.indigo,label:"⏱ ${r["dur"]}"),
                  ]),
                ],
              ]),
            )),
          ]);
        }),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 14B: ALERT HISTORY
// ════════════════════════════════════════════════
class AlertHistoryScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const AlertHistoryScreen({super.key,required this.go,required this.T});
  @override State<AlertHistoryScreen> createState() => _AlertHistoryScreenState();
}

class _AlertHistoryScreenState extends State<AlertHistoryScreen> {
  String weekFilter="This Week";

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final history = [
      {"date":"Today","events":[
        {"id":1,"icon":"🚨","title":"SOS Alert — Emma","desc":"Emma pressed SOS button near School zone","time":"5m ago","color":T.red,"resolved":false},
        {"id":2,"icon":"📍","title":"Geofence Exit — Leo","desc":"Leo left the School safe zone boundary","time":"12m ago","color":T.orange,"resolved":false},
        {"id":3,"icon":"⚠️","title":"Unusual Route — Liam","desc":"Liam took an unexpected route home","time":"2h ago","color":T.yellow,"resolved":true},
      ]},
      {"date":"Yesterday","events":[
        {"id":4,"icon":"🔋","title":"Low Battery — Emma","desc":"Emma's band dropped below 15%","time":"Yesterday 4:30 PM","color":T.yellow,"resolved":true},
        {"id":5,"icon":"✅","title":"Safe Zone Entry — Emma","desc":"Emma safely arrived at Home zone","time":"Yesterday 3:50 PM","color":T.green,"resolved":true},
        {"id":6,"icon":"⌚","title":"Band Offline — Liam","desc":"Liam's band lost GPS connection for 10 min","time":"Yesterday 2:00 PM","color":T.sub,"resolved":true},
      ]},
      {"date":"Monday","events":[
        {"id":7,"icon":"📍","title":"Geofence Exit — Emma","desc":"Emma left the Playground zone","time":"Mon 5:20 PM","color":T.orange,"resolved":true},
        {"id":8,"icon":"🚨","title":"SOS Alert — Emma","desc":"False alarm — Emma accidentally pressed SOS","time":"Mon 1:15 PM","color":T.red,"resolved":true},
      ]},
    ];
    final allEvents = history.expand((g)=>(g["events"] as List)).toList();
    final totalAlerts = allEvents.length;
    final resolved = allEvents.where((e)=>e["resolved"]==true).length;

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Alert History",sub:"Full log of all alerts",onBack:()=>widget.go("notifs"),T:T),
        GridView.count(
          crossAxisCount:3,crossAxisSpacing:8,mainAxisSpacing:8,childAspectRatio:1.5,
          shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
          children:[
            ["🚨",totalAlerts.toString(),"Total Alerts",T.red],
            ["✅",resolved.toString(),"Resolved",T.green],
            ["⏳",(totalAlerts-resolved).toString(),"Pending",T.orange],
          ].map((s)=>Container(
            padding:const EdgeInsets.all(10),
            decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(14)),
            child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
              Text(s[0] as String,style:const TextStyle(fontSize:20)),
              const SizedBox(height:4),
              Text(s[1] as String,style:TextStyle(color:s[3] as Color,fontSize:20,fontWeight:FontWeight.w900)),
              Text(s[2] as String,style:TextStyle(color:T.sub,fontSize:10)),
            ]),
          )).toList(),
        ),
        const SizedBox(height:14),
        SingleChildScrollView(
          scrollDirection:Axis.horizontal,
          child:Row(children:["Today","This Week","This Month","All Time"].map((f)=>GestureDetector(
            onTap:()=>setState(()=>weekFilter=f),
            child:Container(margin:const EdgeInsets.only(right:7),padding:const EdgeInsets.symmetric(horizontal:14,vertical:6),
              decoration:BoxDecoration(color:weekFilter==f?T.cyan:T.card2,borderRadius:BorderRadius.circular(20),border:Border.all(color:weekFilter==f?T.cyan:T.border)),
              child:Text(f,style:TextStyle(color:weekFilter==f?Colors.black:T.sub,fontSize:12,fontWeight:weekFilter==f?FontWeight.w700:FontWeight.w400))),
          )).toList()),
        ),
        const SizedBox(height:14),
        ...history.map((group)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Padding(padding:const EdgeInsets.only(bottom:8),
            child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
              Text((group["date"] as String).toUpperCase(),style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
              Text("${(group["events"] as List).length} alerts",style:TextStyle(color:T.muted,fontSize:10)),
            ])),
          ...(group["events"] as List).map((e)=>Container(
            margin:const EdgeInsets.only(bottom:8),
            padding:const EdgeInsets.fromLTRB(14,12,14,12),
            decoration:BoxDecoration(
              color:T.card,borderRadius:BorderRadius.circular(14),
              border:Border.all(color:e["resolved"]==true?T.border:(e["color"] as Color).withOpacity(0.27)),
            ),
            child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Container(width:40,height:40,decoration:BoxDecoration(color:(e["color"] as Color).withOpacity(0.09),borderRadius:BorderRadius.circular(12)),
                child:Center(child:Text(e["icon"] as String,style:const TextStyle(fontSize:18)))),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
                  Flexible(child:Text(e["title"] as String,style:TextStyle(color:e["resolved"]==true?T.text:e["color"] as Color,fontSize:13,fontWeight:FontWeight.w700))),
                  Container(margin:const EdgeInsets.only(left:8),padding:const EdgeInsets.symmetric(horizontal:8,vertical:2),
                    decoration:BoxDecoration(color:e["resolved"]==true?T.green.withOpacity(0.09):(e["color"] as Color).withOpacity(0.09),borderRadius:BorderRadius.circular(10)),
                    child:Text(e["resolved"]==true?"✓ Resolved":"● Active",style:TextStyle(color:e["resolved"]==true?T.green:e["color"] as Color,fontSize:9,fontWeight:FontWeight.w700))),
                ]),
                const SizedBox(height:4),
                Text(e["desc"] as String,style:TextStyle(color:T.sub,fontSize:11)),
                const SizedBox(height:4),
                Text("🕐 ${e["time"]}",style:TextStyle(color:T.muted,fontSize:10)),
              ])),
            ]),
          )),
          const SizedBox(height:8),
        ])),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 15: CONNECT DEVICE
// ════════════════════════════════════════════════
class ConnectDeviceScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const ConnectDeviceScreen({super.key,required this.go,required this.T});
  @override State<ConnectDeviceScreen> createState() => _ConnectDeviceScreenState();
}

class _ConnectDeviceScreenState extends State<ConnectDeviceScreen> {
  String? method;
  bool scanning=false,found=false,connected=false;
  String deviceId="";
  int dots=0;
  Timer? _timer;

  void startScan() {
    setState(()=>scanning=true);
    _timer?.cancel();
    int dotCount=0;
    _timer = Timer.periodic(const Duration(milliseconds:400),(t){setState(()=>dots=dotCount++%4);});
    Future.delayed(const Duration(seconds:3),(){
      _timer?.cancel();
      setState((){found=true;scanning=false;});
    });
  }

  @override void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Connect Device",sub:"Link a GPS tracker or wristband",
          onBack:()=>method!=null?setState(()=>method=null):widget.go("dashboard"),T:T),

        if(method==null)...[
          Padding(padding:const EdgeInsets.symmetric(vertical:14),child:Column(children:[
            const Text("⌚",style:TextStyle(fontSize:64)),
            const SizedBox(height:12),
            Text("Choose Connection Method",style:TextStyle(color:T.text,fontSize:16,fontWeight:FontWeight.w700)),
            const SizedBox(height:4),
            Text("Select how you want to pair your child's device",style:TextStyle(color:T.sub,fontSize:12)),
          ])),
          ...[["📷","Scan QR Code","Quick scan from device screen","qr"],["🔢","Enter Device ID","Type the ID printed on your device","id"],["📶","Bluetooth Scan","Auto-detect nearby KidCloud devices","bt"]].map((m)=>GestureDetector(
            onTap:()=>setState(()=>method=m[3]),
            child:Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(16),
              decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16)),
              child:Row(children:[
                Container(width:52,height:52,decoration:BoxDecoration(color:T.cyan.withOpacity(0.08),borderRadius:BorderRadius.circular(16),border:Border.all(color:T.cyan.withOpacity(0.18))),
                  child:Center(child:Text(m[0],style:const TextStyle(fontSize:26)))),
                const SizedBox(width:14),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(m[1],style:TextStyle(color:T.text,fontSize:14,fontWeight:FontWeight.w700)),
                  const SizedBox(height:2),
                  Text(m[2],style:TextStyle(color:T.sub,fontSize:11)),
                ])),
                Text("›",style:TextStyle(color:T.sub,fontSize:18)),
              ]),
            ),
          )),
          Text("LINKED DEVICES",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
          const SizedBox(height:8),
          ...kidsData.map((k)=>Container(margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.fromLTRB(14,12,14,12),
            decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(14)),
            child:Row(children:[
              Container(width:36,height:36,decoration:BoxDecoration(color:k.color.withOpacity(0.09),borderRadius:BorderRadius.circular(10)),child:const Center(child:Text("⌚",style:TextStyle(fontSize:18)))),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text("KidCloud Band — ${k.name}",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w700)),
                Text("ID: ${k.device}",style:TextStyle(color:T.sub,fontSize:11)),
              ])),
              Pill(color:T.green,label:"● Online"),
            ]),
          )),
        ],

        if(method=="qr")...[
          Container(
            height:220,margin:const EdgeInsets.symmetric(vertical:8),
            decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(20),border:Border.all(color:T.border)),
            child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
              Container(width:140,height:140,margin:const EdgeInsets.only(bottom:12),
                decoration:BoxDecoration(borderRadius:BorderRadius.circular(16),border:Border.all(color:T.cyan,width:2,style:BorderStyle.solid)),
                child:Padding(padding:const EdgeInsets.all(16),child:GridView.count(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,
                  children:List.generate(4,(_)=>Container(decoration:BoxDecoration(color:T.cyan.withOpacity(0.09),borderRadius:BorderRadius.circular(8)))),
                ))),
              Text("Point camera at device QR code",style:TextStyle(color:T.sub,fontSize:12)),
            ])),
          ),
          AppBtn(label:"📷 Simulate QR Scan",onTap:()=>setState(()=>connected=true),T:T),
          if(connected)...[
            const SizedBox(height:12),
            Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:T.green.withOpacity(0.08),borderRadius:BorderRadius.circular(14),border:Border.all(color:T.green)),
              child:Column(children:[
                const Text("✅",style:TextStyle(fontSize:32)),
                const SizedBox(height:6),
                Text("Device Connected!",style:TextStyle(color:T.green,fontSize:14,fontWeight:FontWeight.w800)),
                const SizedBox(height:12),
                AppBtn(label:"Go to Dashboard",onTap:()=>widget.go("dashboard"),T:T),
              ])),
          ],
        ],

        if(method=="id")...[
          const Center(child:Padding(padding:EdgeInsets.symmetric(vertical:16),child:Text("🔢",style:TextStyle(fontSize:48)))),
          AppInput(label:"Device ID",placeholder:"e.g. KC-A2F3",icon:"⌚",value:deviceId,onChanged:(v)=>setState(()=>deviceId=v.toUpperCase()),T:T),
          Center(child:Padding(padding:const EdgeInsets.only(bottom:16),child:Text("Find the Device ID on the back of the band or in the packaging box.",textAlign:TextAlign.center,style:TextStyle(color:T.sub,fontSize:11)))),
          AppBtn(label:"🔗 Link Device",onTap:()=>setState(()=>connected=true),T:T),
          if(connected)...[
            const SizedBox(height:12),
            Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:T.green.withOpacity(0.08),borderRadius:BorderRadius.circular(14),border:Border.all(color:T.green)),
              child:Column(children:[
                Text("✅ ${deviceId.isEmpty?"KC-A2F3":deviceId} Connected!",style:TextStyle(color:T.green,fontSize:14,fontWeight:FontWeight.w800)),
                const SizedBox(height:12),
                AppBtn(label:"Go to Dashboard",onTap:()=>widget.go("dashboard"),T:T),
              ])),
          ],
        ],

        if(method=="bt")...[
          Center(child:Padding(padding:const EdgeInsets.fromLTRB(0,16,0,18),child:Column(children:[
            const Text("📶",style:TextStyle(fontSize:64)),
            const SizedBox(height:8),
            Text(connected?"✅ Paired!":found?"Device Found!":scanning?"Scanning${"."*dots}":"Ready to Scan",style:TextStyle(color:T.text,fontSize:15,fontWeight:FontWeight.w700)),
          ]))),
          if(!found&&!scanning) AppBtn(label:"📡 Start Bluetooth Scan",onTap:startScan,T:T),
          if(found&&!connected)...[
            ...[{"name":"KidCloud Band #A2F3","model":"v2 Pro","sig":94},{"name":"KidCloud Band #C4D2","model":"v1","sig":71}].map((d)=>GestureDetector(
              onTap:()=>setState(()=>connected=true),
              child:Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(14),
                decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(14)),
                child:Row(children:[
                  Container(width:44,height:44,decoration:BoxDecoration(color:T.blue.withOpacity(0.09),borderRadius:BorderRadius.circular(12)),child:const Center(child:Text("⌚",style:TextStyle(fontSize:22)))),
                  const SizedBox(width:12),
                  Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                    Text(d["name"] as String,style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w700)),
                    Text("KidCloud ${d["model"]} · Signal ${d["sig"]}%",style:TextStyle(color:T.sub,fontSize:11)),
                  ])),
                  Text("›",style:TextStyle(color:T.cyan,fontSize:18)),
                ]),
              ),
            )),
          ],
          if(connected)...[
            Container(padding:const EdgeInsets.all(14),margin:const EdgeInsets.only(bottom:12),decoration:BoxDecoration(color:T.green.withOpacity(0.08),borderRadius:BorderRadius.circular(14),border:Border.all(color:T.green)),
              child:Center(child:Text("✅ Band Connected!",style:TextStyle(color:T.green,fontSize:14,fontWeight:FontWeight.w800)))),
            AppBtn(label:"Go to Dashboard 🎉",onTap:()=>widget.go("dashboard"),T:T),
          ],
        ],
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 16: SETTINGS
// ════════════════════════════════════════════════
class SettingsScreen extends StatefulWidget {
  final void Function(String) go;
  final bool dark;
  final ValueChanged<bool> setDark;
  final AppTheme T;
  const SettingsScreen({super.key,required this.go,required this.dark,required this.setDark,required this.T});
  @override State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String lang="English";
  bool notif=true,loc=true;

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final groups = [
      {"title":"Children","items":[
        {"ic":"👧","n":"Manage Children","d":"View & edit child profiles","s":"dashboard"},
        {"ic":"➕","n":"Add Child","d":"Register a new child","s":"addchild"},
      ]},
      {"title":"Safety & Privacy","items":[
        {"ic":"🛡️","n":"Safe Zones","d":"Manage geofences","s":"safezone"},
        {"ic":"📞","n":"Emergency Contacts","d":"SOS contact list","s":"emergency"},
        {"ic":"🔒","n":"Privacy Settings","d":"Data sharing & permissions","s":"settings"},
      ]},
      {"title":"Notifications & Devices","items":[
        {"ic":"🔔","n":"Notification Settings","d":"Alert preferences","s":"notifpref"},
        {"ic":"⌚","n":"Connected Devices","d":"Manage wristbands","s":"connectdevice"},
      ]},
      {"title":"Account","items":[
        {"ic":"🔑","n":"Change Password","d":"Update your password","s":"settings"},
        {"ic":"💎","n":"Subscription","d":"Premium · Renews Mar 2026","s":"settings"},
        {"ic":"❓","n":"Help & Support","d":"FAQs and contact support","s":"settings"},
      ]},
    ];

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,14,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text("Settings",style:TextStyle(color:T.text,fontSize:20,fontWeight:FontWeight.w800)),
        const SizedBox(height:18),
        // Profile card
        Container(
          padding:const EdgeInsets.all(18),margin:const EdgeInsets.only(bottom:20),
          decoration:BoxDecoration(
            borderRadius:BorderRadius.circular(20),border:Border.all(color:T.border),
            gradient:LinearGradient(colors:[T.card,T.card2]),
          ),
          child:Row(children:[
            Container(width:60,height:60,
              decoration:BoxDecoration(shape:BoxShape.circle,color:T.cyan.withOpacity(0.09),border:Border.all(color:T.cyan,width:3)),
              child:const Center(child:Text("👨",style:TextStyle(fontSize:30)))),
            const SizedBox(width:14),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text("Alex Johnson",style:TextStyle(color:T.text,fontSize:16,fontWeight:FontWeight.w800)),
              Text("alex@email.com",style:TextStyle(color:T.sub,fontSize:12)),
              const SizedBox(height:4),
              Pill(color:T.yellow,label:"✨ Premium"),
            ])),
            Container(padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:T.card2,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(10)),
              child:Text("✏️",style:TextStyle(color:T.sub))),
          ]),
        ),

        // Appearance
        Text("APPEARANCE",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
        const SizedBox(height:8),
        Container(
          margin:const EdgeInsets.only(bottom:16),
          decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16)),
          child:Column(children:[
            Padding(padding:const EdgeInsets.fromLTRB(14,13,14,13),child:Row(children:[
              Container(width:36,height:36,decoration:BoxDecoration(color:T.cyan.withOpacity(0.07),borderRadius:BorderRadius.circular(10)),child:Center(child:Text(widget.dark?"🌙":"☀️"))),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text("Dark Mode",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600)),
                Text("Switch app appearance",style:TextStyle(color:T.sub,fontSize:11)),
              ])),
              AppToggle(on:widget.dark,onToggle:()=>widget.setDark(!widget.dark),T:T),
            ])),
            AppDivider(T:T),
            Padding(padding:const EdgeInsets.fromLTRB(14,13,14,13),child:Row(children:[
              Container(width:36,height:36,decoration:BoxDecoration(color:T.cyan.withOpacity(0.07),borderRadius:BorderRadius.circular(10)),child:const Center(child:Text("🌐"))),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text("Language",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600)),
                Text(lang,style:TextStyle(color:T.sub,fontSize:11)),
              ])),
              Row(children:["English","Malay","中文"].map((l)=>GestureDetector(
                onTap:()=>setState(()=>lang=l),
                child:Container(margin:const EdgeInsets.only(left:5),padding:const EdgeInsets.symmetric(horizontal:8,vertical:4),
                  decoration:BoxDecoration(color:lang==l?T.cyan.withOpacity(0.09):T.card2,borderRadius:BorderRadius.circular(8),border:Border.all(color:lang==l?T.cyan:T.border)),
                  child:Text(l,style:TextStyle(color:lang==l?T.cyan:T.sub,fontSize:10))),
              )).toList()),
            ])),
          ]),
        ),

        // Groups
        ...groups.map((group)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Text((group["title"] as String).toUpperCase(),style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
          const SizedBox(height:8),
          Container(
            margin:const EdgeInsets.only(bottom:14),
            decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16),clipBehavior:Clip.hardEdge),
            child:Column(
              children:(group["items"] as List).asMap().entries.map((e){
                final i=e.key; final item=e.value as Map;
                return Column(children:[
                  GestureDetector(
                    onTap:()=>widget.go(item["s"] as String),
                    child:Padding(padding:const EdgeInsets.fromLTRB(14,12,14,12),child:Row(children:[
                      Container(width:36,height:36,decoration:BoxDecoration(color:T.cyan.withOpacity(0.06),borderRadius:BorderRadius.circular(10)),child:Center(child:Text(item["ic"] as String))),
                      const SizedBox(width:12),
                      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                        Text(item["n"] as String,style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600)),
                        Text(item["d"] as String,style:TextStyle(color:T.sub,fontSize:11)),
                      ])),
                      Text("›",style:TextStyle(color:T.sub)),
                    ])),
                  ),
                  if(i<(group["items"] as List).length-1) AppDivider(T:T),
                ]);
              }).toList(),
            ),
          ),
        ])),

        // Quick toggles
        Text("QUICK TOGGLES",style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1)),
        const SizedBox(height:8),
        Container(
          margin:const EdgeInsets.only(bottom:20),
          decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16),clipBehavior:Clip.hardEdge),
          child:Column(children:[
            Padding(padding:const EdgeInsets.fromLTRB(14,13,14,13),child:Row(children:[
              Container(width:36,height:36,decoration:BoxDecoration(color:T.cyan.withOpacity(0.06),borderRadius:BorderRadius.circular(10)),child:const Center(child:Text("🔔"))),
              const SizedBox(width:12),
              Expanded(child:Text("Push Notifications",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600))),
              AppToggle(on:notif,onToggle:()=>setState(()=>notif=!notif),T:T),
            ])),
            AppDivider(T:T),
            Padding(padding:const EdgeInsets.fromLTRB(14,13,14,13),child:Row(children:[
              Container(width:36,height:36,decoration:BoxDecoration(color:T.cyan.withOpacity(0.06),borderRadius:BorderRadius.circular(10)),child:const Center(child:Text("📍"))),
              const SizedBox(width:12),
              Expanded(child:Text("Location Sharing",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600))),
              AppToggle(on:loc,onToggle:()=>setState(()=>loc=!loc),T:T),
            ])),
          ]),
        ),
        AppBtn(label:"🚪 Sign Out",variant:BtnVariant.ghost,T:T),
        const SizedBox(height:24),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 17: EMERGENCY CONTACTS
// ════════════════════════════════════════════════
class _Contact {
  final int id;
  final String name,rel,phone,avatar;
  final bool primary;
  _Contact({required this.id,required this.name,required this.rel,required this.phone,required this.avatar,required this.primary});
}

class EmergencyScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const EmergencyScreen({super.key,required this.go,required this.T});
  @override State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  bool adding=false;
  final contacts=[
    _Contact(id:1,name:"Sarah Johnson",rel:"Mother",phone:"+60 12-345 6789",avatar:"👩",primary:true),
    _Contact(id:2,name:"James Johnson",rel:"Father",phone:"+60 11-234 5678",avatar:"👨",primary:false),
    _Contact(id:3,name:"Dr. Aisha Lim",rel:"Pediatrician",phone:"+60 3-1234 5678",avatar:"👩‍⚕️",primary:false),
  ];

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Emergency Contacts",sub:"SOS alert recipients",onBack:()=>widget.go("dashboard"),T:T,
          rightEl:GestureDetector(
            onTap:()=>setState(()=>adding=!adding),
            child:Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),
              decoration:BoxDecoration(color:T.red.withOpacity(0.08),borderRadius:BorderRadius.circular(10),border:Border.all(color:T.red)),
              child:Text("+ Add",style:TextStyle(color:T.red,fontSize:12,fontWeight:FontWeight.w700))),
          ),
        ),
        Container(
          padding:const EdgeInsets.fromLTRB(14,10,14,10),margin:const EdgeInsets.only(bottom:16),
          decoration:BoxDecoration(color:T.orange.withOpacity(0.08),borderRadius:BorderRadius.circular(12),border:Border.all(color:T.orange.withOpacity(0.25))),
          child:Row(children:[const Text("ℹ️",style:TextStyle(fontSize:18)),const SizedBox(width:10),Expanded(child:Text("These contacts are notified instantly when your child presses SOS or leaves a safe zone.",style:TextStyle(color:T.sub,fontSize:11,height:1.65)))]),
        ),
        if(adding)...[
          Container(
            padding:const EdgeInsets.all(16),margin:const EdgeInsets.only(bottom:14),
            decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(16),border:Border.all(color:T.red.withOpacity(0.25))),
            child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text("➕ New Emergency Contact",style:TextStyle(color:T.red,fontSize:13,fontWeight:FontWeight.w700)),
              const SizedBox(height:12),
              AppInput(label:"Full Name",placeholder:"Contact name",icon:"👤",T:T),
              AppInput(label:"Relationship",placeholder:"e.g. Father, Doctor",icon:"🔗",T:T),
              AppInput(label:"Phone Number",placeholder:"+60 1X XXX XXXX",icon:"📱",T:T,keyboardType:TextInputType.phone),
              Row(children:[
                Expanded(child:AppBtn(label:"Save",onTap:()=>setState(()=>adding=false),variant:BtnVariant.danger,T:T)),
                const SizedBox(width:8),
                Expanded(child:AppBtn(label:"Cancel",onTap:()=>setState(()=>adding=false),variant:BtnVariant.ghost,T:T)),
              ]),
            ]),
          ),
        ],
        ...contacts.map((c)=>Container(
          margin:const EdgeInsets.only(bottom:10),
          padding:const EdgeInsets.all(14),
          decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(16),border:Border.all(color:c.primary?T.red.withOpacity(0.33):T.border,width:1.5)),
          child:Row(children:[
            Container(width:48,height:48,decoration:BoxDecoration(shape:BoxShape.circle,color:T.red.withOpacity(0.08),border:Border.all(color:T.red.withOpacity(0.27),width:2)),
              child:Center(child:Text(c.avatar,style:const TextStyle(fontSize:24)))),
            const SizedBox(width:12),
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(children:[
                Text(c.name,style:TextStyle(color:T.text,fontSize:14,fontWeight:FontWeight.w700)),
                if(c.primary)...[const SizedBox(width:6),Pill(color:T.red,label:"Primary")],
              ]),
              Text(c.rel,style:TextStyle(color:T.sub,fontSize:11)),
              Text(c.phone,style:TextStyle(color:T.cyan,fontSize:12,fontWeight:FontWeight.w600)),
            ])),
            Column(children:[
              Container(width:32,height:32,decoration:BoxDecoration(color:T.green.withOpacity(0.08),borderRadius:BorderRadius.circular(10),border:Border.all(color:T.green.withOpacity(0.27))),
                child:const Center(child:Text("📞",style:TextStyle(fontSize:15)))),
              const SizedBox(height:6),
              Container(width:32,height:32,decoration:BoxDecoration(color:T.card2,borderRadius:BorderRadius.circular(10),border:Border.all(color:T.border)),
                child:const Center(child:Text("✏️",style:TextStyle(fontSize:15)))),
            ]),
          ]),
        )),
        const SizedBox(height:16),
      ]),
    );
  }
}

// ════════════════════════════════════════════════
//   SCREEN 18: NOTIFICATION PREFERENCES
// ════════════════════════════════════════════════
class NotifPrefScreen extends StatefulWidget {
  final void Function(String) go;
  final AppTheme T;
  const NotifPrefScreen({super.key,required this.go,required this.T});
  @override State<NotifPrefScreen> createState() => _NotifPrefScreenState();
}

class _NotifPrefScreenState extends State<NotifPrefScreen> {
  Map<String,bool> prefs={
    "sos":true,"geo":true,"bat":true,"route":true,"act":false,"weekly":false,"band":true,
  };

  void toggle(String k) => setState(()=>prefs[k]=!prefs[k]!);

  @override
  Widget build(BuildContext context) {
    final T = widget.T;
    final groups = [
      {"title":"🚨 Safety","items":[
        {"key":"sos","label":"SOS Button Pressed","desc":"Immediate alert","urgent":true},
        {"key":"geo","label":"Geofence Alert","desc":"Zone entry / exit","urgent":true},
      ]},
      {"title":"⌚ Device","items":[
        {"key":"bat","label":"Low Battery","desc":"Below 20%","urgent":false},
        {"key":"band","label":"Band Disconnected","desc":"Connection lost","urgent":false},
      ]},
      {"title":"📊 Activity","items":[
        {"key":"route","label":"Route Completed","desc":"Child arrived safely","urgent":false},
        {"key":"act","label":"Activity Goals","desc":"Step milestones","urgent":false},
        {"key":"weekly","label":"Weekly Report","desc":"Every Sunday","urgent":false},
      ]},
    ];

    return SingleChildScrollView(
      padding:const EdgeInsets.fromLTRB(16,16,16,0),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        TopBar(title:"Notification Settings",sub:"Alert preferences",onBack:()=>widget.go("settings"),T:T),
        Container(
          padding:const EdgeInsets.all(14),margin:const EdgeInsets.only(bottom:16),
          decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16)),
          child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text("Alert Methods",style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w700)),
            const SizedBox(height:10),
            Row(children:[
              for(final m in [["📱","Push",true],["💬","SMS",true],["📧","Email",false]])...[
                Expanded(child:Container(
                  padding:const EdgeInsets.fromLTRB(6,10,6,10),
                  decoration:BoxDecoration(
                    color:(m[2] as bool)?T.cyan.withOpacity(0.08):T.card2,
                    borderRadius:BorderRadius.circular(12),
                    border:Border.all(color:(m[2] as bool)?T.cyan:T.border,width:1.5),
                  ),
                  child:Column(children:[
                    Text(m[0] as String,style:const TextStyle(fontSize:20)),
                    const SizedBox(height:4),
                    Text(m[1] as String,style:TextStyle(color:(m[2] as bool)?T.cyan:T.sub,fontSize:11,fontWeight:(m[2] as bool)?FontWeight.w700:FontWeight.w400)),
                  ]),
                )),
                const SizedBox(width:8),
              ],
            ]),
          ]),
        ),
        ...groups.map((g)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Padding(padding:const EdgeInsets.only(bottom:8),child:Text(g["title"] as String,style:TextStyle(color:T.sub,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1,))),
          Container(
            margin:const EdgeInsets.only(bottom:14),
            decoration:BoxDecoration(color:T.card,border:Border.all(color:T.border),borderRadius:BorderRadius.circular(16),clipBehavior:Clip.hardEdge),
            child:Column(
              children:(g["items"] as List).asMap().entries.map((e){
                final i=e.key; final item=e.value as Map;
                final urgent = item["urgent"] as bool;
                return Column(children:[
                  Padding(padding:const EdgeInsets.fromLTRB(14,12,14,12),child:Row(children:[
                    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                      Row(children:[
                        Text(item["label"] as String,style:TextStyle(color:T.text,fontSize:13,fontWeight:FontWeight.w600)),
                        if(urgent)...[const SizedBox(width:6),Pill(color:T.red,label:"Urgent")],
                      ]),
                      Text(item["desc"] as String,style:TextStyle(color:T.sub,fontSize:11)),
                    ])),
                    AppToggle(on:prefs[item["key"]]??false,onToggle:()=>toggle(item["key"] as String),color:urgent?T.red:T.cyan,T:T),
                  ])),
                  if(i<(g["items"] as List).length-1) AppDivider(T:T),
                ]);
              }).toList(),
            ),
          ),
        ])),
        const SizedBox(height:16),
      ]),
    );
  }
}
