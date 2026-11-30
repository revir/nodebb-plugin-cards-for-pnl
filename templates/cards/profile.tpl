<div class="profile-card" data-username="{username}" data-uid="{uid}">
    <div class="profile-card-cover-container">
        <div class="profile-card-cover rounded-top" style="background-image: url({cover:url}); background-position: {cover:position};">
            <div class="profile-card-avatar">
                <a href="{config.relative_path}/user/{userslug}">
                    {{buildAvatar(@value, "56px", true)}}
                </a>
            </div>
            <div class="dropdown card-fab">
                <button type="button" class="btn btn-light btn-sm rounded-circle dropdown-toggle" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                    <i class="fa-solid fa-ellipsis-vertical fa-width-auto"></i>
                </button>
                <ul class="dropdown-menu dropdown-menu-end p-1">
                    {{{ if (!isSelf && (!config.disableChat && hasPrivateChat)) }}}
                    <li>
                        <a class="dropdown-item rounded-1" component="account/chat" href="#">{{tx("user:chat-with", txEscape(username))}}</a>
                    </li>
                    <li class="dropdown-divider"></li>
                    {{{ end }}}
                    <li>
                        <a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}" class="inline-block" id="profile">{{tx("user:profile")}}</a>
                    </li>

                    <li class="dropdown-divider"></li>
                    <li><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/following">{{tx("user:following")}}</a></li>
                    <li><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/followers">{{tx("user:followers")}}</a></li>
                    <li class="dropdown-divider"></li>
                    <li><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/topics">{{tx("global:topics")}}</a></li>
                    <li><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/posts">{{tx("global:posts")}}</a></li>
                    <li><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/groups">{{tx("global:header.groups")}}</a></li>

                    {{{ each profile_links }}}
                    {{{ if (./id == "info")}}}
                    <li class="dropdown-divider"></li>
                    <li id="{./id}" class="plugin-link {{{ if ./public }}}public{{{ else }}}private{{{ end }}}"><a class="dropdown-item rounded-1" href="{config.relative_path}/user/{userslug}/{./route}"><i class="fa fa-fw {./icon}"></i> {{tx(./name)}}</a></li>
                    {{{ end }}}
                    {{{ end }}}
                </ul>
            </div>
        </div>
    </div>

    <div class="profile-card-info">
        <!-- who: the name, and the group badge as the card's only coloured pill -->
        <div class="profile-card-identity">
            <a class="fullname" href="{config.relative_path}/user/{userslug}">{{{ if fullname }}}{fullname}{{{ else }}}{username}{{{ end }}}</a>
            {{{ if fullname }}}
            <div class="username">@{username}</div>
            {{{ end }}}
            {{{ if selectedGroup.length }}}
            <div class="profile-card-badges">
                {{{ each selectedGroup }}}
                {{{ if ./slug }}}
                <!-- IMPORT partials/groups/badge.tpl -->
                {{{ end }}}
                {{{ end }}}
            </div>
            {{{ end }}}
        </div>

        {{{ if aboutme }}}
        <p class="aboutme">{aboutme}</p>
        {{{ end }}}

        <!-- plain text rather than pills, so they don't compete with the badge -->
        {{{ if (fluentLanguages.length || learningLanguages.length) }}}
        <dl class="user-languages">
            {{{ if fluentLanguages.length }}}
            <dt>{{tx("pnlpal:fluent-languages")}}</dt>
            <dd>{{{ each fluentLanguages }}}<span class="language">{./flag} {./name}</span>{{{ end }}}</dd>
            {{{ end }}}
            {{{ if learningLanguages.length }}}
            <dt>{{tx("pnlpal:learning-languages")}}</dt>
            <dd>{{{ each learningLanguages }}}<span class="language">{./flag} {./name}</span>{{{ end }}}</dd>
            {{{ end }}}
        </dl>
        {{{ end }}}

        <div class="account-stats">
            <div class="stat">
                <div class="human-readable-number" title="{reputation}">{reputation}</div>
                <span class="stat-label">{{tx("global:reputation")}}</span>
            </div>

            <div class="stat">
                <div class="human-readable-number" title="{postcount}">{postcount}</div>
                <span class="stat-label">{{tx("global:posts")}}</span>
            </div>

            <div class="stat">
                <div class="human-readable-number" title="{followerCount}">{followerCount}</div>
                <span class="stat-label">{{tx("user:followers")}}</span>
            </div>
        </div>

        <div class="profile-meta">
            {{{ if location }}}
            <span><i class="fa fa-fw fa-location-dot" aria-hidden="true"></i> {location}</span>
            {{{ end }}}

            {{{ if websiteName }}}
            <span><i class="fa fa-fw fa-link" aria-hidden="true"></i> <a href="{websiteLink}" target="_blank" rel="nofollow">{websiteName}</a></span>
            {{{ end }}}

            {{{ if email }}}
            <span><i class="fa fa-fw fa-envelope" aria-hidden="true"></i> {email} <i class="fa fa-eye-slash {emailClass}" title="{{tx("user:email-hidden")}}"></i></span>
            {{{ end }}}

            {{{ if isAdmin }}}
            {{{ if proStatus }}}
            <span class="pro-status pro-status-{proStatus}" title="{{{ if proSource }}}{proSource}{{{ end }}}"><i class="fa fa-fw fa-crown" aria-hidden="true"></i> Pro: {proStatus}</span>
            {{{ end }}}
            <span>{{tx("user:joined")}} <span class="timeago" title="{joindateISO}"></span></span>
            <span>{{tx("user:lastonline")}} <span class="timeago" title="{lastonlineISO}"></span></span>
            {{{ end }}}
        </div>

        <!-- chat leads: practising together is what people come here for -->
        {{{ if !isSelf }}}
        <div class="profile-card-actions">
            {{{ if !config.disableChat }}}
            <a component="account/chat" href="#" class="btn btn-primary btn-sm"><i class="fa fa-fw fa-comment"></i> {{tx("user:chat")}}</a>
            {{{ end }}}
            <a component="account/follow" href="#" class="btn btn-outline-secondary btn-sm {{{ if isFollowing }}}hide{{{ end }}}">{{tx("user:follow")}}</a>
            <a component="account/unfollow" href="#" class="btn btn-outline-secondary btn-sm {{{ if !isFollowing }}}hide{{{ end }}}">{{tx("user:unfollow")}}</a>
        </div>
        {{{ end }}}
    </div>
</div>
