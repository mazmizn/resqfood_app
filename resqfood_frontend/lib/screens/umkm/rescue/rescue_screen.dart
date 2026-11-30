part of '../../umkm_home_screen.dart';


class _RescuePage extends StatefulWidget {
  const _RescuePage();

  @override
  State<_RescuePage> createState() => _RescuePageState();
}

class _RescuePageState extends State<_RescuePage> {
  @override
  Widget build(BuildContext context) => _RescueDashboard(
    onStartRescue: () =>
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const _StartRescuePage())),
  );
}
