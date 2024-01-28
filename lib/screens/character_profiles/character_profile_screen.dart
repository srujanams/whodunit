import 'package:flutter/material.dart';
import 'package:whodunit/screens/models/character_model.dart';

class CharScreen extends StatelessWidget {
  const CharScreen({Key? key, required this.user}) : super(key: key);

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'lib/images/backgrounds/background_V2.png',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, 0),
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.9),
                ],
                radius: 1.0,
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: MediaQuery.of(context).size.height / 2,
                pinned: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                flexibleSpace: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        user.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 25),
                          _buildText(user.name, fontSize: 28, fontWeight: FontWeight.bold),
                          _buildSection('Status', ' ${user.status}'),
                          const SizedBox(height: 40),
                          if (user.status == 'Dead') ...[
                            _buildSection('Manner of Death', '${user.mannerOfDeath}'),
                            const SizedBox(height: 25),
                          ],
                          _buildSection('Background', '${user.background}'),
                          const SizedBox(height: 25),
                          _buildSection('Accusation', '${user.accusation}'),
                          const SizedBox(height: 25),
                          _buildSection('The Invitation', '${user.reason}'),
                          const SizedBox(height: 25),
                          _buildSection('Personality', ''),
                          const SizedBox(height: 10),
                          _buildPersonalityRow(context),
                          const SizedBox(height: 40),
                          if (user.status == 'Dead') ...[
                            _buildSection('Poem', ''),
                            const SizedBox(height: 10),
                            _buildSection('', '${user.poem}', textStyle: const TextStyle(fontSize: 18, fontFamily: 'New Century Schoolbook', fontWeight: FontWeight.normal, fontStyle: FontStyle.italic)),
                          ],
                          const SizedBox(height: 25),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],),);
  }

  Widget _buildText(String text, {double? fontSize, FontWeight? fontWeight}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 18,
        fontWeight: FontWeight.normal,
        fontFamily: 'New Century Schoolbook',
        color: Colors.white,
      ),
    );
  }

  Widget _buildSection(String heading, String text, {TextStyle? textStyle}) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'New Century Schoolbook',
          color: Colors.white,
        ),
        children: [
          if (heading.isNotEmpty) ...[
            TextSpan(text: '$heading: '),
          ],
          TextSpan(
            text: text,
            style: textStyle ?? const TextStyle(fontSize: 18, fontWeight: FontWeight.normal, fontFamily: 'New Century Schoolbook', color: Colors.white),
          ),
        ],
      ),
      textAlign: TextAlign.justify,
    );
  }

  Widget _buildPersonalityRow(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      thickness: 4.0,
      radius: const Radius.circular(3.0), // Adjust the radius of the scrollbar thumb
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16.0), // Add padding to the bottom
        scrollDirection: Axis.horizontal,
        child: Row(
          children: user.personality.map(
                (trait) {
              return Row(
                children: [
                  Text(
                    trait,
                    style: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'New Century Schoolbook',
                      color: Colors.white,
                    ),
                  ),
                  if (user.personality.last != trait) // Add separator if not the last trait
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        ' | ',
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: 'New Century Schoolbook',
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              );
            },
          ).toList(),
        ),
      ),
    );
  }

}
