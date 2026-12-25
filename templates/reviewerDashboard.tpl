{**
 * plugins/generic/reviewerCertificate/templates/reviewerDashboard.tpl
 *
 * Copyright (c) 2024
 * Distributed under the GNU GPL v3.
 *
 * Certificate download button for reviewer dashboard
 *}

{if $showCertificateButton && $certificateUrl}
	<div id="reviewerCertificateModal" class="reviewer-certificate-modal-overlay" role="dialog" aria-modal="true" aria-labelledby="reviewerCertificateModalTitle" style="position: fixed; inset: 0; z-index: 99999; display: flex; align-items: center; justify-content: center; padding: 16px; background: rgba(0, 0, 0, 0.45);">
		<div class="reviewer-certificate-section" style="position: relative; width: 100%; max-width: 460px; margin: 0; padding: 24px 24px 20px; background: #ffffff; border: 1px solid #b0d4f1; border-radius: 8px; box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25); text-align: left;">
			<button type="button" id="reviewerCertificateModalClose" aria-label="Close" style="position: absolute; top: 10px; right: 12px; border: 0; background: transparent; color: #666; font-size: 24px; line-height: 1; cursor: pointer;">&times;</button>
			<h3 id="reviewerCertificateModalTitle" style="margin: 0 24px 8px 0; color: #0066cc; font-size: 18px;">
				<span class="fa fa-certificate" style="margin-right: 8px;"></span>
				{translate key="plugins.generic.reviewerCertificate.certificateAvailable"}
			</h3>
			<p style="margin: 10px 0 16px; color: #333; line-height: 1.5;">
				{translate key="plugins.generic.reviewerCertificate.certificateAvailableDescription"}
			</p>
			<a href="{$certificateUrl}" class="pkp_button certificate-download-button" target="_blank" style="display: inline-block; padding: 10px 20px; background: #0066cc; color: #fff; text-decoration: none; border-radius: 4px; font-weight: 600;">
				<span class="fa fa-download" style="margin-right: 6px;"></span>
				{translate key="plugins.generic.reviewerCertificate.downloadCertificate"}
			</a>
			{if !$certificateExists}
				<p class="description" style="margin: 12px 0 0; font-size: 0.9em; color: #666;">
					{translate key="plugins.generic.reviewerCertificate.certificateWillBeGenerated"}
				</p>
			{/if}
			<p style="margin: 14px 0 0;">
				<a href="{url page="certificate" op="myCertificates"}" style="color: #0066cc; text-decoration: underline; font-size: 0.95em;">
					{translate key="plugins.generic.reviewerCertificate.myCertificates.viewAll"}
				</a>
			</p>
		</div>
	</div>
	<script>
		(function() {
			var overlay = document.getElementById('reviewerCertificateModal');
			var closeBtn = document.getElementById('reviewerCertificateModalClose');
			if (!overlay) return;
			function closeModal() { overlay.style.display = 'none'; }
			if (closeBtn) closeBtn.addEventListener('click', closeModal);
			overlay.addEventListener('click', function(e) { if (e.target === overlay) closeModal(); });
			document.addEventListener('keydown', function(e) { if (e.key === 'Escape') closeModal(); });
		})();
	</script>
{/if}
