Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068454;
	b=MoitD48ftshuLiqTuJy4YMsirpvxz+PFHlDGcjP4dbs7HQW2aL7WkBjwml6raNsL5UYw
	 oVIt/kxd2QPuVM9yyMemPsCcJMWCpSpAW1PN1trGGTwRPPr0KFowQONfPXx3kYylFL5wB
	 LIM20ttiEpsY8EQ4rh77usYujDNjsvfYJr4e732UpMTlmusdum1BJTZlBuaZiKEHhNQKh
	 QdHEMr96CsbMNT07JobvY1bXtmMvQ3e5wx0EWH//QR61mb2IcSRK1syU1WsA7qqJxaS/p
	 G8Y7TJdceZGhl/aSve9I9SFoKqEgJq/x4s6q/if3/6E0UIbMQnkFO5nhw1ef71n+dhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068454;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=aBI2m3zfcWd1SOrkJNAxSD78vd+nkSEcPweHoXcE5Rw=;
	b=tQ6zjTlaVrV7rQ4zOMkPMEEUuqi51JP/twrIoikF734fP9Ww8EpkftJcJd2zMLGNfeM6
	 /pIWreB3fZT4UEJcSiv+TDz8NxdoQqCRUgd4pCZg31uazd2lqQvRoencd6iGpCBS3l74p
	 n9DihUnRVBasPKUBbuSFhEZKd5nfSNlyiWTeLh+TRdagdiNIehijhYlaJshFHQCapW7lW
	 EZv3h7sLPLqoBcGnnKp33ANXLVKrvemlVumk09jZMD0HF2aRPctgzFIHy1pPtlcsT4BVF
	 dTRowbh+JhCc86oHaeT/cQXwWJevWmVWZoGJWSnoKLUcdPck4SyoXNdyhp2g4p5E8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7tNnCOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A6606A31F;
	Wed, 23 Dec 2026 23:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7tNnCOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2101F000E8;
	Wed, 23 Dec 2026 23:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068454;
	bh=aBI2m3zfcWd1SOrkJNAxSD78vd+nkSEcPweHoXcE5Rw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=j7tNnCOYsy/BJ9YbLVy11j2OEr3OdWhoKPOy8VDBC+H2BBcYt2k7yxXwEuTUYgtNw
	 FQRD48vQPatNXLkZ8LiyUgIkmGxeDn+uSrIP1hJVonJ+bT01MIWpzEuxynZOPLQ/9V
	 r8O0/NrpVuwK/wg3+aYWuIUyMe1PELpqceXTNKMfcenztbnA8LWbYIDEy5RLVqYKu3
	 vuFiSHDRvVyY3XrEkK7t/RU0cRwm32pH/cc/fQ/YUII+zD7J+QtdTV0vgvY+etZmXk
	 LP174OEE1d/HKz0fU1yuZV7unsCMxVXEWrxofGuk66cjqS3tLQg1FFGbhvA0xSNIiv
	 /29sObbCeWHsg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 9EAC9380823D;
	Wed, 23 Dec 2026 23:27:34 +0000 (UTC)
Subject: Re: [GIT PULL] remoteproc updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223162842.42775-1-andersson@kernel.org>
References: <20261223162842.42775-1-andersson@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223162842.42775-1-andersson@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git tags/rproc-v7.5
X-PR-Tracked-Commit-Id: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 78986c5082469998bcaf33d21c8459ef6b84f091
Message-Id: <179806845339.2030591.789782273777776203.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:33 +0000
To: Bjorn Andersson <andersson@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>, Francesco Valla <francesco@valla.it>, Atul Akella <atul.akella@gmail.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>, Chrispine Tinega <dev@chrispinetinega.com>, Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>, Richard Acayan <mailingradian@gmail.com>, =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Yonghao Zhang <hyz3367@gmail.com>, Bhargav Joshi <j.bhargav.u@gmail.com>, Hari Nagalla <hnagalla@ti.com>, Ian Rogers <irogers@google.com>, Philipp Zabel <p.zabel@pengutronix.de>, Richard Leitner <richard.leitner@linux.dev>, Rob Herring <robh@kernel.org>, Sailesh Nandanavanam <saileshnandanavanam@gmail.com>, Suyuan Wang <stevewong@hust.edu.cn>, Weidong Wang <weidongw@illinois.edu>, Yuho Choi <oss.patchbox@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 10:28:42 -0600:

> https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git tags/rproc-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/78986c5082469998bcaf33d21c8459ef6b84f091

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
