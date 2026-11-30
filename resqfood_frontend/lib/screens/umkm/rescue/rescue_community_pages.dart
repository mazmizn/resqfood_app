part of '../../umkm_home_screen.dart';

class _SearchingCommunitiesPage extends StatelessWidget {
  const _SearchingCommunitiesPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Image.asset('assets/images/logo2.png', height: 220),
            const SizedBox(height: 34),
            Text(
              l10n.text('searching_communities'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                l10n.text('communities_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('keep_waiting'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const _CommunityFoundPage(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('cancel')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityFoundPage extends StatelessWidget {
  const _CommunityFoundPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Text(
              l10n.text('community_found'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                l10n.text('nearby_community_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const SizedBox(height: 30),
            const _CommunityCard(),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('accept'),
                    onPressed: () {
                      _message(context, 'Community berhasil dipilih');
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('search_again')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

