import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/model/get_booking_details/get_booking_details_model.dart'
    as booking_details;
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/features/main/my_bookings/widgets/title_with_value_view.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';

/// Shows a single pet of a (possibly multi-pet) booking together with the
/// before/after images uploaded for that pet only.
class PetDetailsCard extends StatelessWidget {
  final booking_details.Pet pet;
  final int index;

  const PetDetailsCard({super.key, required this.pet, required this.index});

  @override
  Widget build(BuildContext context) {
    final petNumber = pet.petIndex ?? (index + 1);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.colorScheme.inverseSurface,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Row(
              children: [
                Expanded(
                  child: CommonText.medium(
                    S.current.pet_details_number(petNumber),
                    size: 14,
                    color: context.colorScheme.inversePrimary,
                  ),
                ),
                if ((pet.status ?? "").isNotEmpty) _StatusChip(status: pet.status!),
              ],
            ),
          ),
          const Gap(12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleWithValueView(
                  label: S.current.pet_name,
                  value: pet.petName ?? "-",
                ),
                const Gap(10),
                TitleWithValueView(
                  label: S.current.pet_type,
                  value: pet.petType ?? "-",
                ),
                const Gap(10),
                TitleWithValueView(
                  label: S.current.breed,
                  value: pet.breed ?? "-",
                ),
                const Gap(10),
                TitleWithValueView(
                  label: S.current.age,
                  value: pet.age?.toString() ?? "-",
                ),
                const Gap(10),
                TitleWithValueView(
                  label: S.current.slot_time,
                  value: pet.slotTime ?? "-",
                ),
                if ((pet.technician ?? "").isNotEmpty) ...[
                  const Gap(10),
                  TitleWithValueView(
                    label: "Technician",
                    value: pet.technician!,
                  ),
                ],
                if ((pet.health ?? "").isNotEmpty) ...[
                  const Gap(10),
                  TitleWithValueView(label: "Health", value: pet.health!),
                ],
              ],
            ),
          ),
          const Gap(16),
          BookingImagesSection(
            title: S.current.before,
            emptyLabel: S.current.no_before_images_available,
            images: pet.beforeImages,
          ),
          const Gap(14),
          BookingImagesSection(
            title: S.current.after,
            emptyLabel: S.current.no_after_images_available,
            images: pet.afterImages,
          ),
        ],
      ),
    );
  }
}

class BookingImagesSection extends StatelessWidget {
  final String title;
  final String emptyLabel;
  final List<booking_details.Image> images;
  final double horizontalPadding;

  const BookingImagesSection({
    super.key,
    required this.title,
    required this.emptyLabel,
    required this.images,
    this.horizontalPadding = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: horizontalPadding),
          child: CommonText.medium(
            title,
            size: 14,
            color: context.colorScheme.inversePrimary,
          ),
        ),
        const Gap(10),
        if (images.isEmpty)
          Padding(
            padding: EdgeInsets.only(left: horizontalPadding),
            child: Text(
              emptyLabel,
              style: TextStyle(color: context.colorScheme.outline),
            ),
          )
        else
          SizedBox(
            height: 70,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              itemCount: images.length,
              separatorBuilder: (_, _) => const Gap(8),
              itemBuilder: (_, i) {
                final imageUrl = images[i].url ?? "";
                return Container(
                  width: 70,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: context.colorScheme.primary,
                  ),
                  child:
                      imageUrl.isEmpty
                          ? null
                          : Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (_, _, _) => Icon(
                                  Icons.broken_image_outlined,
                                  color: context.colorScheme.outline,
                                ),
                          ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final isCompleted = status.toLowerCase() == "completed";
    final color =
        isCompleted ? Colors.green.shade700 : context.colorScheme.outline;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color, width: 0.5),
      ),
      child: CommonText.regular(status, size: 11, color: color),
    );
  }
}
