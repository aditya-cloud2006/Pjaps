{*
 * plugins/themes/probsciProV2/templates/frontend/components/header.tpl
 *}
<!doctype html>
<html lang="{$currentLocale|replace:'_':'-'|escape}" xml:lang="{$currentLocale|replace:'_':'-'|escape}">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
	<title>{$pageTitleTranslated|strip_tags|escape}{if $currentContext} — {$currentContext->getLocalizedName()|escape}{/if}</title>
	{load_header context="frontend"}
	{load_stylesheet context="frontend"}
	<script>
		document.documentElement.className = 'js';
		window.PROBSCI_COVER_URL = "{$probsciCoverUrl|escape:'javascript'}";
		window.PROBSCI_SEARCH_URL = "{url page="search" op="search"}";
	</script>
</head>
<body class="pkp_page_{$requestedPage|escape|default:'index'} pkp_op_{$requestedOp|escape|default:'index'}">
	{if $probsciParticlesEnabled}
		<canvas id="field" aria-hidden="true"></canvas>
	{/if}

	{assign var="journalTitle" value=$currentContext->getLocalizedName()|default:"Probecell Science"}
	{assign var="homeUrl" value={url page="index"}}
	{assign var="isHome" value=($requestedPage == 'index' || $requestedPage == '')}

	<header>
		<div class="w">
			<a class="logo" href="{if $isHome}#top{else}{$homeUrl}{/if}">
				<i></i>
				<span>{$journalTitle|escape}<small>E-ISSN {$probsciEIssn|escape}</small></span>
			</a>
			<nav aria-label="{translate key="common.navigation.site"}">
				<a href="{if $isHome}#about{else}{url page="about"}{/if}">{translate key="navigation.about"}</a>
				<a href="{if $isHome}#articles{else}{url page="issue" op="current"}{/if}">Latest issue</a>
				<a href="{if $isHome}#authors{else}{url page="about" op="submissions"}{/if}">For authors</a>
				<a href="{if $isHome}#archives{else}{url page="issue" op="archive"}{/if}">{translate key="navigation.archives"}</a>
				<a href="{if $isHome}#particulars{else}{url page="about" op="editorialTeam"}{/if}">Editorial board</a>
				<a href="{if $isHome}#contact{else}{url page="about" op="contact"}{/if}">Contact</a>
				{if $isUserLoggedIn}
					<a href="{url page="submissions"}">{translate key="navigation.dashboard"}</a>
				{else}
					<a href="{url page="login"}">{translate key="user.login"}</a>
				{/if}
			</nav>
			<button class="icon" id="search" type="button" aria-label="Search articles (Ctrl K)">
				<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="11" cy="11" r="7"/><path d="m20 20-4-4"/></svg>
			</button>
			<a class="btn solid sm" href="{url page="submission" op="wizard"}">Submit article</a>
			<button class="icon" id="menu" type="button" aria-label="Menu" aria-expanded="false">☰</button>
		</div>
	</header>

	{if $isHome}
		<nav class="rail" aria-label="Sections">
			<a href="#top"><span>Home</span></a>
			<a href="#about"><span>About</span></a>
			<a href="#issue"><span>Current Issue</span></a>
			<a href="#articles"><span>Articles</span></a>
			<a href="#authors"><span>For authors</span></a>
			<a href="#archives"><span>Archives</span></a>
			<a href="#particulars"><span>Particulars</span></a>
			<a href="#contact"><span>Contact</span></a>
		</nav>
	{/if}

	<main id="top">
