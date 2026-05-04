import 'dart:math';

import 'package:flutter/material.dart';

class LevelNode extends StatefulWidget {
  const LevelNode({
    required this.levelNumber,
    required this.locationName,
    required this.isLocked,
    required this.isCurrent,
    required this.starsEarned,
    required this.onTap,
    this.showAvatar = false,
    this.avatarName = 'Sebastian',
    this.enableFloatingAnimation = true,
    this.regularNodeSize = 70,
    this.currentNodeSize = 78,
    this.labelMaxWidth = 108,
    this.labelFontSize = 10,
    this.showLocationLabel = true,
    super.key,
  });

  final int levelNumber;
  final String locationName;
  final bool isLocked;
  final bool isCurrent;
  final int starsEarned;
  final bool showAvatar;
  final String avatarName;
  final bool enableFloatingAnimation;
  final double regularNodeSize;
  final double currentNodeSize;
  final double labelMaxWidth;
  final double labelFontSize;
  final bool showLocationLabel;
  final VoidCallback? onTap;

  @override
  State<LevelNode> createState() => _LevelNodeState();
}

class _LevelNodeState extends State<LevelNode>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  bool _isHovered = false;
  bool _isPressed = false;

  bool get _isCleared => widget.starsEarned > 0;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );

    if (widget.isCurrent && widget.enableFloatingAnimation) {
      _floatController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant LevelNode oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool shouldFloat = widget.isCurrent && widget.enableFloatingAnimation;
    final bool wasFloating =
        oldWidget.isCurrent && oldWidget.enableFloatingAnimation;

    if (shouldFloat != wasFloating) {
      if (shouldFloat) {
        _floatController.repeat();
      } else {
        _floatController.stop();
        _floatController.value = 0;
      }
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double nodeSize = widget.isCurrent
        ? widget.currentNodeSize
        : widget.regularNodeSize;
    final bool compact = widget.regularNodeSize <= 62;
    final Color nodeColor;

    if (widget.isLocked) {
      nodeColor = const Color(0xFF9EA6B2);
    } else if (widget.isCurrent) {
      nodeColor = const Color(0xFFFFC83D);
    } else if (_isCleared) {
      nodeColor = const Color(0xFF43A047);
    } else {
      nodeColor = const Color(0xFF6BCBFF);
    }

    return AnimatedBuilder(
      animation: _floatController,
      builder: (BuildContext context, Widget? child) {
        final bool isHouseLocation =
            widget.locationName.toLowerCase() == 'house';
        final bool isLevelOneHouse =
          isHouseLocation && widget.levelNumber == 1;
        final double floatingOffset =
            (widget.isCurrent && widget.enableFloatingAnimation)
            ? sin(_floatController.value * pi * 2) * 5
            : 0;
        final double targetScale = _isPressed
            ? 0.93
            : (_isHovered ? 1.05 : (widget.isCurrent ? 1.02 : 1));

        return Transform.translate(
          offset: Offset(0, floatingOffset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (widget.showAvatar)
                Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 8 : 9,
                    vertical: compact ? 4 : 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      CircleAvatar(
                        radius: compact ? 9 : 10,
                        backgroundColor: Color(0xFF6A4C93),
                        foregroundColor: Colors.white,
                        child: Icon(Icons.person, size: compact ? 11 : 12),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        widget.avatarName,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: compact ? 9 : 10,
                        ),
                      ),
                    ],
                  ),
                ),
              MouseRegion(
                cursor: widget.isLocked
                    ? SystemMouseCursors.forbidden
                    : SystemMouseCursors.click,
                onEnter: (_) {
                  setState(() {
                    _isHovered = true;
                  });
                },
                onExit: (_) {
                  setState(() {
                    _isHovered = false;
                    _isPressed = false;
                  });
                },
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapDown: widget.isLocked
                      ? null
                      : (_) {
                          setState(() {
                            _isPressed = true;
                          });
                        },
                  onTapCancel: () {
                    setState(() {
                      _isPressed = false;
                    });
                  },
                  onTapUp: (_) {
                    setState(() {
                      _isPressed = false;
                    });
                  },
                  onTap: widget.isLocked ? null : widget.onTap,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      AnimatedScale(
                        duration: const Duration(milliseconds: 120),
                        scale: targetScale,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 140),
                          width: nodeSize,
                          height: nodeSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: nodeColor,
                            border: Border.all(
                              color: Colors.white,
                              width: widget.isCurrent ? 4 : 3,
                            ),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: widget.isCurrent
                                    ? const Color(0x44FFB300)
                                    : const Color(0x33000000),
                                blurRadius: widget.isCurrent ? 18 : 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: <Widget>[
                              Text(
                                '${widget.levelNumber}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: widget.isCurrent
                                      ? (compact ? 24 : 30)
                                      : (compact ? 20 : 24),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              if (widget.isLocked)
                                Positioned(
                                  right: compact ? 6 : 8,
                                  bottom: compact ? 6 : 8,
                                  child: Container(
                                    width: compact ? 18 : 22,
                                    height: compact ? 18 : 22,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xCC374151),
                                    ),
                                    child: Icon(
                                      Icons.lock,
                                      color: Colors.white,
                                      size: compact ? 11 : 14,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      // Stars below the circle
                      if (_isCleared)
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: LayoutBuilder(
                            builder:
                                (
                                  BuildContext context,
                                  BoxConstraints constraints,
                                ) {
                                  final double baseIconSize = compact ? 28 : 36;
                                  final double maxAllowedWidth =
                                      widget.labelMaxWidth;
                                  final double availableWidth =
                                      constraints.maxWidth.isFinite
                                      ? min(
                                          constraints.maxWidth,
                                          maxAllowedWidth,
                                        )
                                      : maxAllowedWidth;
                                  final double totalSpacing = 12;
                                  final double iconSize = min(
                                    baseIconSize,
                                    max((availableWidth - totalSpacing) / 3, 0),
                                  );

                                  return SizedBox(
                                    width: availableWidth,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List<Widget>.generate(3, (
                                        int index,
                                      ) {
                                        final bool earned =
                                            index < widget.starsEarned;
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: SizedBox(
                                            width: iconSize,
                                            height: iconSize,
                                            child: Icon(
                                              earned
                                                  ? Icons.star
                                                  : Icons.star_border,
                                              size: iconSize,
                                              color: earned
                                                  ? const Color(0xFFFFC83D)
                                                  : const Color(0xFF9EA4B3),
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  );
                                },
                          ),
                        ),
                      if (widget.showLocationLabel)
                        Padding(
                          padding: EdgeInsets.only(
                            top: isLevelOneHouse ? 6 : 3,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: widget.labelMaxWidth,
                            ),
                            child: Align(
                              alignment:
                                  isLevelOneHouse
                                      ? Alignment.centerLeft
                                      : Alignment.center,
                              child: Transform.translate(
                                offset: isLevelOneHouse
                                    ? Offset(compact ? -24 : -34, 4)
                                    : Offset.zero,
                                child: Text(
                                  widget.locationName,
                                  textAlign: isLevelOneHouse
                                      ? TextAlign.left
                                      : TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        widget.labelFontSize +
                                        (isHouseLocation ? 2 : 1),
                                    fontWeight: FontWeight.w700,
                                    shadows: const [
                                      Shadow(
                                        color: Colors.black54,
                                        offset: Offset(0, 1),
                                        blurRadius: 3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
