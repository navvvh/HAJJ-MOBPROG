import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_font.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const PostCard(
          userName: 'Donald Trump',
          postContent: 'Malupiton HAHAHAHAHHAA!',
          date: 'October 11',
          profileImageUrl:
              'https://encrypted-tbn1.gstatic.com/licensed-image?q=tbn:ANd9GcTu-GSY_bXjggu92Go8I0Od4bEoIE-RnSuaCRmN5xcL4lfSDQI169Wyg5hK0VegSLUJjpqlG47veDZ33C0',
          imageUrl:
              'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
          numOfLikes: 100,
        ),
        _buildAdLabel(),
        
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 480.h, // DITO MO PAPALITAN (Dati ay 320.h)
            viewportFraction:
                0.9, // Ginawa nating 0.9 para may gap nang konti sa gilid
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 10.h),

        const PostCard(
          userName: 'Billie Eilish',
          postContent: 'billie mamosa?',
          date: 'December 20',
          profileImageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQZ_mJr_kAUVEwfxtkHCQ6JbeVRYARCO2LxQ&s',
          imageUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc04yA9rpQlwyAs2kV3i9DvprM4WACVUXYIA&s',
          numOfLikes: 200,
        ),
        _buildAdLabel(),
        // Hanapin ang part na ito sa NewsFeedScreen at palitan ang height
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 480.h, // DITO MO PAPALITAN (Dati ay 320.h)
            viewportFraction:
                0.9, // Ginawa nating 0.9 para may gap nang konti sa gilid
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 10.h),

        const PostCard(
          userName: 'Ariana Grande',
          postContent: 'Side to Side!',
          date: 'Nov 28',
          profileImageUrl:
              'https://assets.vogue.com/photos/69022417bcffe9126391ad61/master/w_2560%2Cc_limit/1183133374',
          numOfLikes: 300,
        ),
        _buildAdLabel(),
        // Hanapin ang part na ito sa NewsFeedScreen at palitan ang height
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 480.h, // DITO MO PAPALITAN (Dati ay 320.h)
            viewportFraction:
                0.9, // Ginawa nating 0.9 para may gap nang konti sa gilid
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 10.h),

        const PostCard(
          userName: 'vavarian',
          postContent: 'Sample Post for Lab 6',
          date: 'Just now',
          imageUrl:
              'https://i.redd.it/malupiton-hahaha-v0-wmgp2872lfpd1.jpg?width=720&format=pjpg&auto=webp&s=8e49da6db41187895a71d8e7db3d60dc6ec92c51',
        ),
        _buildAdLabel(),
        // Hanapin ang part na ito sa NewsFeedScreen at palitan ang height
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 480.h, // DITO MO PAPALITAN (Dati ay 320.h)
            viewportFraction:
                0.9, // Ginawa nating 0.9 para may gap nang konti sa gilid
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 10.h),

        const PostCard(
          userName: 'mangtomas',
          postContent: 'tomas is love, tomas is life',
          date: '1 min ago',
          imageUrl:
              'https://nutriasia.com/wp-content/uploads/2023/05/NAI-MANGTOMAS-P2.png',
        ),
        _buildAdLabel(),
        // Hanapin ang part na ito sa NewsFeedScreen at palitan ang height
        CarouselSlider(
          options: CarouselOptions(
            enableInfiniteScroll: false,
            height: 480.h, // DITO MO PAPALITAN (Dati ay 320.h)
            viewportFraction:
                0.9, // Ginawa nating 0.9 para may gap nang konti sa gilid
            padEnds: false,
          ),
          items: carouselItems(),
        ),
        SizedBox(height: 10.h),

        const PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Final Post (Last)',
          date: 'Just now',
        ),
      ],
    );
  }

  Widget _buildAdLabel() {
    return Padding(
      padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 5.h),
      child: CustomFont(
        text: "Advertisement",
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }
}

List<Widget> carouselItems() {
  return [
    const PostCard(
      userName: 'DIOR',
      postContent:
          'Dior Spring Summer 2026 Haute Couture.'
          ' 18th-century portrait miniatures transformed into contemporary treasures as brooches.',
      date: 'Sponsored',
      imageUrl:
          'https://scontent.fmnl17-3.fna.fbcdn.net/v/t39.30808-6/624597012_1362323216080333_9109294161450859478_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=127cfc&_nc_eui2=AeH_azviitmNtAx3rNvKX2caXw6iz8rWhfZfDqLPytaF9qkAhHExd3qggpo1hGGDVJQ3eSWgjDiM1EGUmmu6j-m7&_nc_ohc=CD3Jb-o7afUQ7kNvwEPptF0&_nc_oc=AdkMTqbOZRPCkdAnXeVm7pbb7wK0Inh3QFfhdLe2RR3-92cwMmbc_I9_F14VmpylBIU&_nc_zt=23&_nc_ht=scontent.fmnl17-3.fna&_nc_gid=aB6xNmuoq3prbJUjPY0b9w&oh=00_AfvvYLh_KlyfM1NENfFdTbZaujBRFxNMTgba8A3bcsPVjg&oe=69866DDD',
      profileImageUrl:
          'https://scontent.fmnl17-3.fna.fbcdn.net/v/t39.30808-6/441066235_790633143249346_2494802165255311610_n.jpg?_nc_cat=1&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeESBL6LV06KVVSJ2zizG0t3iiunVsqifgKKK6dWyqJ-AkENxPCPQcU6Nify4Dzt03OogRbrkCRyX06wT5xde0Mp&_nc_ohc=k8eOXkg5_PsQ7kNvwEIOgfZ&_nc_oc=AdlKJTVTL6EArjSoP9IwlTvQezoBn-LSPmvm21tEB3QJZWFHYZKFun-PW8_9mEABanM&_nc_zt=23&_nc_ht=scontent.fmnl17-3.fna&_nc_gid=g44szaHVShMu_ZbEEr4AYQ&oh=00_AfuYZMx5rrZtf46gfCpahsjx8AIMKMDnpMK1qXJvLGh-mQ&oe=698673FD',
    ),
    const PostCard(
      userName: 'Bottega Veneta',
      postContent:
          'Discover the new Spring Summer 2026 collection.'
          ' Embrace vibrant colors and bold designs that redefine elegance.',
      date: 'Sponsored',
      imageUrl:
          'https://www.net-a-porter.com/variants/images/1647597342778249/e2/w2000_a3-4_q60.jpg',
      profileImageUrl:
          'https://scontent.fmnl17-6.fna.fbcdn.net/v/t39.30808-6/355836785_645245444296564_249275516730598738_n.png?_nc_cat=109&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeEl-WU2QQhYXz3T6e2RD_WjpktVmpDxVymmS1WakPFXKej9hVC3u22q9D1mq4rPlIHHRQ0lsg5zBqeI3v89CFTH&_nc_ohc=IvEfGRuG1KkQ7kNvwG2BECo&_nc_oc=AdkecVOYg-fkWCL9KfLMtD-TxRF6Jo-2C1zgV-qJXyFQm57_tmzCX8CkEy5pwFudev0&_nc_zt=23&_nc_ht=scontent.fmnl17-6.fna&_nc_gid=ONWAOWN0PfeVu_NHItNpmw&oh=00_AftCMw_lBscsUA3vETEdvtXYcvPyNiYRC9rWbNS4gNM1Fg&oe=69865726',
    ),
    const PostCard(
      userName: 'Hermes',
      postContent:
          'Step into the men’s winter 2026 collection, that combines technical fabrics with the most classic forms.',
      date: 'Sponsored',
      imageUrl:
          'https://scontent.fmnl17-4.fna.fbcdn.net/v/t39.30808-6/621650056_1311705671004264_8922272910231791507_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=127cfc&_nc_eui2=AeHWOAoMVm3uEeVKszfu5bIU_SUDhqUil5L9JQOGpSKXkjLQCDfoVofqeWaiH5b5ENEgEm8jZReOLBK17RxW96_C&_nc_ohc=PZkzkkhyH4cQ7kNvwH5Ko70&_nc_oc=Adm67NUsGpwlCZ-J6sLP_7UGs_bI3Z9Dat-ar7EhvPc1RMV__9vf0eixwn6Te7qeOwg&_nc_zt=23&_nc_ht=scontent.fmnl17-4.fna&_nc_gid=1MX3O2KdlXINbIKZXTDP8A&oh=00_AfvkY3gqkY2TidX8D-H0gs1Ff5wKHB3jIdB2gz_-dhgQFg&oe=6986708E',
      profileImageUrl:
          'https://scontent.fmnl17-7.fna.fbcdn.net/v/t39.30808-6/360114781_661927639315407_3026823054685456075_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeGcCpWZ-PqB-boyts2DLVFGMtVDAHc-QV8y1UMAdz5BX_W1MvxdnHfr6rWiYBpN-fNIIxdf8sWpA860ajr8mKSS&_nc_ohc=uihzur22BmQQ7kNvwHiYHM_&_nc_oc=AdmVCyS5PwkTC7GJj-a8bHHrlEM8cTdTmsB9RQWaGp5MueavgCinTlt23NO0ibz6dyk&_nc_zt=23&_nc_ht=scontent.fmnl17-7.fna&_nc_gid=oRejoRBbBI_twEhGJWbwiA&oh=00_Afv0qXFQ5alOdExpVsL6Mj8q3fK_qP9FFr7tqdHTjuSFOQ&oe=6986761E',
    ),
    const PostCard(
      userName: 'Richard Mille',
      postContent:
          'RM 33-02 Automatic, a modern reinterpretation of the classic round watch. a fusion of technical innovation and timeless design. Its skeletonized movement is visible from both sides, showcasing the intricate mechanics within a sleek, round case.',
      date: 'Sponsored',
      imageUrl:
          'https://scontent.fmnl17-7.fna.fbcdn.net/v/t39.30808-6/548052505_1183928787092302_2665126804371812338_n.jpg?stp=dst-jpg_s590x590_tt6&_nc_cat=108&ccb=1-7&_nc_sid=127cfc&_nc_eui2=AeEisv9cRbWRKN-2los3bR2SEfV6A1P2bhoR9XoDU_ZuGmvmryzhBaMLEaD6daE1DFRPwxhCf5KbWCc_WnZbfupB&_nc_ohc=V-kK0yIMKxMQ7kNvwGGsUgZ&_nc_oc=Adl9ZrnZCSZTGO22qy3X1WK6cQQeZAUGjSiOsCFdnXYefOPvQBIEgrFh7kK9-OvZTvA&_nc_zt=23&_nc_ht=scontent.fmnl17-7.fna&_nc_gid=hP_rfxMV7S0mX173DAj9Iw&oh=00_Afup7o2VpgFooSgo7kTK-3agesm__gYUSOF5NwgOGW8vRA&oe=69865192',
      profileImageUrl:
          'https://scontent.fmnl17-6.fna.fbcdn.net/v/t39.30808-6/352373313_156200984116796_836296796601031198_n.jpg?_nc_cat=109&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeHSbSkHT2DrMgQED4426U8Sf4CassDyofF_gJqywPKh8Yc5JnlRraEvrKEwJg3dGj8sNqkmLWKzgCulJ_b1k9yk&_nc_ohc=Qjk_pMWKaagQ7kNvwFRTO6d&_nc_oc=AdlVW-XkIicG9obm-aQNYdqhDvt6jQQm6uvi8Np1dolVpC8t72a__L24017cnuNZvgI&_nc_zt=23&_nc_ht=scontent.fmnl17-6.fna&_nc_gid=4USvKY9eLL6sJLeNn2axnw&oh=00_Aft0_uEfiWTVefb_BKVYa3lnOjbLSO3ypKKUHDb-SJ8BxQ&oe=69867793',
    ),
    const PostCard(
      userName: 'Patek Philippe',
      postContent:
          'aquanaut luau 5268/200R-001'
          ' A limited edition of 300 pieces celebrating the 20th anniversary of the Aquanaut collection, the Ref. 5268/200R-001 Luau features a rose gold case with a brown dial adorned with a tropical motif and a matching brown composite strap.',
      date: 'Sponsored',
      imageUrl:
          'https://cdn.shopify.com/s/files/1/0612/0354/6292/files/Patek_Philippe_Aquanaut_Black.jpg',
      profileImageUrl:
          'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/352225610_955832235619290_810373160450869773_n.png?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeGzOfyhsssvZNp49LpGjb9Tw5r2thVM5vPDmva2FUzm83lxP69cOQAXhOGUJHiq7fTrL-aNfbRjhhHMRS3JICQM&_nc_ohc=X1ym8FNlOQgQ7kNvwGlzA8-&_nc_oc=Adn6MZ3CQxFYBP3xxM29DOAy-dzIrS2eT7Npd2921o0j5B660dN5o2oq3iPaxG99rF0&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=H-966h-8JmApSN2nEl57MA&oh=00_AfvFqV1FMe9mR-hgfRtDJ1KTJn8oA0aoW-N8lFvsOm62kA&oe=69865646',
    ),
  ];
}
