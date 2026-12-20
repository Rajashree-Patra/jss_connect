import 'package:flutter/material.dart';
import '../theme/jss_theme.dart';
import '../widgets/jss_geometric_background.dart';

class AboutJssmvpScreen extends StatelessWidget {
  const AboutJssmvpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: JSSColors.surfaceWhite,
        elevation: 1,
        titleSpacing: 0,
        title: const Text(
          'About JSSMVP',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: JSSColors.primaryMaroon,
            fontSize: 16,
          ),
        ),
        iconTheme: const IconThemeData(color: JSSColors.primaryMaroon),
      ),
      body: JSSGeometricBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'About JSS Mahavidyapeetha (JSSMVP)',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: JSSColors.primaryMaroon,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              const Text(
                'JSS Mahavidyapeetha Trust & History',
                style: TextStyle(
                  color: JSSColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Centered Swamiji Image Container
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: JSSColors.goldenAccent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/SWAMIJI.jpg',
                    fit: BoxFit.contain,
                    height: 300,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        width: 200,
                        color: JSSColors.primaryMaroon.withValues(alpha: 0.1),
                        child: const Center(
                          child: Icon(
                            Icons.person,
                            size: 60,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Institutional History & Description Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: JSSColors.goldenAccent.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.account_balance_rounded,
                          color: JSSColors.primaryMaroon,
                          size: 26,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'About JSSMVP',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: JSSColors.primaryMaroon,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 14),
                    Text(
                      'The Jagadguru Veerasimhaasana Peetha was established in the 11th Century A.D. at Sutturu by Adi Jagadguru Sri Shivarathreeshwara Shivayogi Mahaswamiji. Sutturu is a village in Nanjangud taluk, Mysuru District in Karnataka. It is about 28 km from Mysuru city, in the south east direction.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'The Peetha with its high ideals has been making remarkable contribution in religious, social, educational and economic spheres in the state and across the country. It is striving for social development by responding to the community needs. It strongly believes that, unless the problems of the socially backward communities and the poor are taken care, there will not be social development. With this objective, the math has initiated several programmes, while at the same time living up to its principle of “work is worship” and is engaged in raising public awareness on issues of social concern.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Subpart 1: HIS HOLINESS JAGADGURU DR.SRI SHIVARATHRI RAJENDRA MAHASWAMIJI
              JSSAccordionSection(
                title: 'HIS HOLINESS JAGADGURU DR.SRI SHIVARATHRI RAJENDRA MAHASWAMIJI',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: const [
                          Text(
                            'About His Holiness',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF003399),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Jagadguru Dr. Sri Shivarathri Rajendra Mahaswamiji',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF003399),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Founder president of JSS Mahavidyapeetha, Mysuru',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF003399),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'His Holiness Rajaguru Thilaka Jagadguru Dr. Sri Shivarathri Rajendra Mahaswamiji was born in 1916 at Suttur, a village situated on the banks of the holy River Kapila, about 28 km from Mysuru city, Karnataka, India. Suttur is the holy seat of Sri Jagadguru Veerasimhasan Mahasamsthana Math which has a history of more than one thousand years. His Holiness is the 23rd Pontiff in this holy tradition.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'From a young age, with his acute perception and interaction with the rural populace, His Holiness acquired an insight into their social and economic problems that plagued them. These created in him a burning desire to find solutions. In this endeavour, His Holiness traveled to Banaras (Varanasi) to continue his study. But on the persuasion of his predecessor the 22nd Pontiff of Suttur Math, His Holiness Jagadguru Sri Shivarathreeshwara Mahaswamiji, popularly known as Manthra Maharshi, which was also endorsed by His Holiness Sri Gowrishankara Mahaswamiji, Pontiff of Sri Panchagavi Math, Mysuru, a well known scholar at Banaras Hindu University, Sri Rajendra Mahaswamiji changed his decision and came back to Mysuru with an inner urge and eagerness to serve the mankind.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'His Holiness realized that educating the poor was the best way to enable them to tackle their problems themselves. At that time, educational facilities were few and far between in rural areas and beyond the reach of the impoverished rural poor. His Holiness, therefore, accorded great importance to serve the poor, a majority of whom could scarcely afford even a single meal a day. In the beginning, he established many free hostels and educational institutions for spreading education and awareness among the poor. While doing so, the Swamiji gave due importance also to unemployment and other daunting problems of the society. Thus, the idea of the JSS Mahavidyapeetha (JSSMVP), Mysuru, was conceived to tackle these problems through a more organized framework in a well thought out and planned manner.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'The Swamiji with his implicit faith in God created an organization with excellent capabilities, to think, plan and execute his ideals. He achieved great success in whatever he undertook and accomplished so much in his life time.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'His Holiness was indeed an incarnation of selfless service to mankind. He dedicated every minute of his life for over five decades for serving the society selflessly. He set exemplary standards in the service of society in general and the poor in particular in keeping with the lofty ideals and values enshrined in our holy scriptures of yore. His Holiness merged in divinity on the 6th December 1986, blessing his successor to continue the glory of this great institution.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              // Subpart 2: MORE DETAILS OF JSSMVP
              JSSAccordionSection(
                title: 'MORE DETAILS OF JSSMVP',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'The establishment of the Samskritha Paathashala by the 22nd Pontiff Sri Shivarathreeshwara Mahaswamiji who was popularly known as the Mantra Maharshi is a landmark in the history of the Sree Math. When the 23rd Pontiff Jagadguru Dr. Sri Shivaratri Rajendra Mahaswamiji came to Mysuru in 1926 to pursue higher education, he observed that many rural students were in need of food and shelter. He gave them shelter at his own place and this marked the beginning of offering education to poor students. In 1942, a hostel was established and offered free food and hostel facilities for poor rural students. This marked Sree Math’s first step in the field of development of the society.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Instead of making students come to cities for education, Jagadguru Dr. Sri Shivarathri Rajendra Mahaswamiji thought of starting educational institutions in rural areas. In order to make this possible, he started Jagadguru Sri Shivarathreeshwara Mahavidya-peetha in 1954. In order to implement the educational programs, it was registered under the Societies’ Registration Act 1960, vide: Reg. No. 12/1962 on 17-07-1962. With the untiring efforts of His Holiness Jagadguru Dr. Sri Shivarathri Rajendra Mahaswamiji, the Vidyapeetha has witnessed enormous growth in the field of education.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'JSS Mahavidyapeetha which took its first step in the field of education with the starting of a high school has now forayed into Crèches, Primary schools, High schools, Pre-university and Degree Colleges, Law, Engineering, Medicine, Dental Sciences and Pharmacy and has thus provided all classes of the society easy access to educational opportunities. Now, the JSS University, Mysuru (Deemed to be University) has been started and Medical, Dental and Pharmacy Colleges at Mysuru and Ooty are brought under its control since 2008.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'A young child who joins a JSS Institution seeking education may go on to become a scientist, or an engineer or a technologist or a doctor or a philosopher. Jagadguru Sri Shivarathreeshwara Mahavidyapeetha thus has all the facilities that shape the youngster into a good citizen of the country.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Under the leadership of the present pontiff, the 24th Peethadhyaksha, His Holiness Jagadguru Sri Shivarathri Deshikendra Mahaswamiji, the Mahavidyapeetha has not only established educational institutions in places where necessary, it has also made sure that all these institutions impart quality education. Engineering, Medical, Dental and Law colleges run by JSS are reputed to be the best educational institutions of their kind in the state and country. Apart from formal and vocational training, a training institute for Civil Services Examinations (JSSTICE) and Jana Shikshana Samsthans have also been established as the Mahavidyapeetha has realized the need for continuing education.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              // Subpart 3: JSS MEDICAL SERVICE TRUST
              JSSAccordionSection(
                title: 'JSS MEDICAL SERVICE TRUST',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'The JSS Medical Service Trust launched its 1800 bed hospital at Mysuru as part of its social service commitment and has provided good medical services for the rural population in this region. In addition, this hospital is being used as a teaching hospital for students of the JSS Medical College. With the objective of giving good quality education, public schools with CBSE syllabus are established. This includes the residential school at Ooty in Tamilnadu that has the best facilities.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
              //Subpart 4: SUTTURU KSHETRA
              JSSAccordionSection(
                title: 'SUTTURU KSHETRA',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'In Sutturu, around 4,000 underprivileged children from across the state and the country as well, are receiving free primary and high school education. Under this project, students from the 1st to 10th standard are provided with free uniforms, books, boarding and lodging facilities. This project, which reaches out to children without any discrimination of caste and religion, is highly lauded by the public. The JSS Krishi Vignana Kendra (Agricultural Sciences Centre) was established in Suttur in 1994 to improve the economic conditions of farmers in the field of agriculture, animal husbandry and rural development. The centre offers training, transfer of technology, material assistance and holds demonstrations and exhibitions in order to educate the farmers in modern agricultural methods. The publication division not only sponsors priceless books, but is also involved in religious publicity activities.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),

              // Subpart 5: JSSMVP ESTABLISHMENT DETAILS
              JSSAccordionSection(
                title: 'JSSMVP ESTABLISHMENT DETAILS',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'JSS Mahavidyapeetha has expanded its jurisdiction by establishing and registering another Mahavidyapeetha at Ghaziabad in Uttar Pradesh. Through this, it is running an engineering college (JSSATE, Noida) and a public school in Noida, Uttara Pradesh.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'The JSS Mahavidyapeetha has also started a polytechnic for the differently abled (JSSPPH) with the aim of empowering them to have self employment and lead a good life. For the first time in the country, such a polytechnic was started with grant in aid from the World Bank. The students are being trained in several subjects. A hostel for differently abled working women and girl students is also being run.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'It is worth mentioning here about the educational institutions established abroad – JSS Academy of Technical Education, Mauritius and two schools viz. JSS International School and JSS Private School and also JSS Academy, Dubai. The JSS Mahavidyapeetha has been undertaking public welfare programmes in various fields that help the holistic development of the society.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'JSS University of Science & Technology has been established at Mysuru in August 2016. At present, it has several Under Graduate, Post Graduate and Research programmes in Engineering along with MBA programmes.',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: JSSColors.textDark,
                        height: 1.55,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class JSSAccordionSection extends StatefulWidget {
  final String title;
  final Widget? child;

  const JSSAccordionSection({
    super.key,
    required this.title,
    this.child,
  });

  @override
  State<JSSAccordionSection> createState() => _JSSAccordionSectionState();
}

class _JSSAccordionSectionState extends State<JSSAccordionSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: JSSColors.primaryMaroon,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: JSSColors.goldenAccent,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      _isExpanded ? Icons.remove_rounded : Icons.add_rounded,
                      color: JSSColors.goldenAccent,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: JSSColors.goldenAccent, width: 1.5),
                ),
              ),
              child: widget.child ??
                  Text(
                    'Content for ${widget.title} will be displayed here.',
                    style: const TextStyle(
                      color: JSSColors.textDark,
                      fontSize: 13,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}
