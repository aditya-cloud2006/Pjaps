{*
 * plugins/themes/probsciProV2/templates/frontend/pages/submissions.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<span>{translate key="about.submissions"}</span>
			</nav>
			<h1 class="ojs-page-title">{translate key="about.submissions"}</h1>
			<div class="row" style="margin-bottom:28px">
				<a class="btn solid" href="{url page="submission" op="wizard"}">{translate key="submission.submit.newSubmissionSingle"}</a>
			</div>
			{if $currentContext->getLocalizedData('authorGuidelines')}
				<div class="ojs-prose">
					<h2>{translate key="about.authorGuidelines"}</h2>
					{$currentContext->getLocalizedData('authorGuidelines')|strip_unsafe_html}
				</div>
			{/if}
			{if $currentContext->getLocalizedData('copyrightNotice')}
				<div class="ojs-prose" style="margin-top:28px">
					<h2>{translate key="about.copyrightNotice"}</h2>
					{$currentContext->getLocalizedData('copyrightNotice')|strip_unsafe_html}
				</div>
			{/if}
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
