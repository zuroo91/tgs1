import 'package:flutter/material.dart';
import 'package:simmas/section/navbar.dart';
import 'package:simmas/section/hero_section.dart';
import 'package:simmas/section/feature_section.dart';
import 'package:simmas/section/workflow_section.dart';
import 'package:simmas/section/benefit_section.dart';
import 'package:simmas/section/footer_section.dart';
import 'package:simmas/section/cta_section.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {

  final homeKey = GlobalKey();
  final featureKey = GlobalKey();
  final aboutKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollTo(GlobalKey key){
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [

          SingleChildScrollView(
            child: Column(
              children: [

                HeroSection(key: homeKey),

                FeatureSection(key: featureKey),

                WorkflowSection(key: aboutKey),

                BenefitSection(),

                CTASection(
                  onStart: () => scrollTo(homeKey),
                ),
 
                FooterSection(key: contactKey),
              ],
            ),
          ),

          Navbar(
            onHome: ()=>scrollTo(homeKey),
            onFeature: ()=>scrollTo(featureKey),
            onAbout: ()=>scrollTo(aboutKey),
            onContact: ()=>scrollTo(contactKey),
          ),
        ],
      ),
    );
  }
}