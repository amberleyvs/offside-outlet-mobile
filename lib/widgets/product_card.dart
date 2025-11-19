import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';

class ProductAction {
  final String name;
  final IconData icon;
  final Color color;
  ProductAction(this.name, this.icon, this.color);
}

/// card action with color
class ProductCard extends StatelessWidget {
  final ProductAction action;
  final Function(BuildContext) onTap;
  const ProductCard({super.key, required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
    return Card(
      color: action.color, 
      elevation: 1,
      shape: shape,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async => await onTap(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(action.icon, color: Colors.white),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  action.name,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
