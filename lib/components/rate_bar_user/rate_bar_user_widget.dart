import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'rate_bar_user_model.dart';
export 'rate_bar_user_model.dart';

class RateBarUserWidget extends StatefulWidget {
  const RateBarUserWidget({
    super.key,
    this.rate,
  });

  final double? rate;

  @override
  State<RateBarUserWidget> createState() => _RateBarUserWidgetState();
}

class _RateBarUserWidgetState extends State<RateBarUserWidget> {
  late RateBarUserModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RateBarUserModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      itemBuilder: (context, index) => Icon(
        Icons.star_rounded,
        color: FlutterFlowTheme.of(context).warning,
      ),
      direction: Axis.horizontal,
      rating: widget.rate!,
      unratedColor: FlutterFlowTheme.of(context).accent3,
      itemCount: 5,
      itemSize: 24.0,
    );
  }
}
