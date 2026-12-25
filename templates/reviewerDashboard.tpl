{**
 * plugins/generic/reviewerCertificate/templates/reviewerDashboard.tpl
 *
 * Copyright (c) 2024
 * Distributed under the GNU GPL v3.
 *
 * Certificate download box injected directly under "Review Submitted"
 *}

{if $showCertificateButton && $certificateUrl}
	<div id="reviewerCertificateBox" class="reviewer-certificate-section" style="display: none; margin: 12px 0 18px; padding: 15px 18px; background: #f0f8ff; border: 1px solid #b0d4f1; border-radius: 5px;">
		<h3 style="margin-top: 0; color: #0066cc;">
			<span class="fa fa-certificate" style="margin-right: 8px;"></span>
			{translate key="plugins.generic.reviewerCertificate.certificateAvailable"}
		</h3>
		<p style="margin: 8px 0 12px; color: #333;">
			{translate key="plugins.generic.reviewerCertificate.certificateAvailableDescription"}
		</p>
		<a href="{$certificateUrl}" class="pkp_button certificate-download-button" target="_blank" style="display: inline-block; padding: 9px 18px; background: #0066cc; color: #fff; text-decoration: none; border-radius: 3px; font-weight: 600;">
			<span class="fa fa-download" style="margin-right: 5px;"></span>
			{translate key="plugins.generic.reviewerCertificate.downloadCertificate"}
		</a>
		{if !$certificateExists}
			<p class="description" style="margin-top: 10px; font-size: 0.9em; color: #666;">
				{translate key="plugins.generic.reviewerCertificate.certificateWillBeGenerated"}
			</p>
		{/if}
		<p style="margin: 10px 0 0;">
			<a href="{url page="certificate" op="myCertificates"}" style="color: #0066cc; text-decoration: underline;">
				{translate key="plugins.generic.reviewerCertificate.myCertificates.viewAll"}
			</a>
		</p>
	</div>
	<script>
		(function() {
			var box = document.getElementById('reviewerCertificateBox');
			if (!box) return;

			function placeBox() {
				var headings = document.querySelectorAll('#reviewTabs h2');
				for (var i = 0; i < headings.length; i++) {
					var h = headings[i];
					if (h.textContent && h.textContent.trim().toLowerCase().indexOf('review submitted') !== -1) {
						h.insertAdjacentElement('afterend', box);
						box.style.display = 'block';
						return true;
					}
				}
				return false;
			}

			if (placeBox()) return;

			var observer = new MutationObserver(function() {
				if (placeBox()) observer.disconnect();
			});
			observer.observe(document.body, { childList: true, subtree: true });
		})();
	</script>
{/if}
