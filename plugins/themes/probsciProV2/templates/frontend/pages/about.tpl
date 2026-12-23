{*
 * plugins/themes/probsciProV2/templates/frontend/pages/about.tpl
 *}
{include file="frontend/components/header.tpl"}

<section class="ojs-page">
	<div class="w">
		<div class="ojs-card">
			<nav class="ojs-breadcrumbs" aria-label="Breadcrumb">
				<a href="{url page="index"}">{translate key="common.homePageHeader.altText"}</a>
				<span>/</span>
				<span>{translate key="about.aboutContext"}</span>
			</nav>
			<h1 class="ojs-page-title">{translate key="about.aboutContext"}</h1>
			<div class="ojs-prose">
				{$currentContext->getLocalizedData('about')|strip_unsafe_html}
			</div>
		</div>
	</div>
</section>

{include file="frontend/components/footer.tpl"}
