Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068457;
	b=bteRTHnsh8kuJyoq+WNcAHz+CVLDpxy30wDIB4kvvHkIs9vnH4zQHlre12EM3i0Ktwhb
	 coh9ZDc5n+PTM0VfErepF2MSesiLLnt8Ia1bExjx3ptatLemy5HoRczk1T62Pkhh9bXzR
	 EZm+PAQvLVQ0bwHVNmqvfshvSvz2RItEpvNdaIPxVcooU8icvw4rNfeJCTILpHf9xd7Sg
	 zyxIRHX7mufuoUdTbmKeYXkzjbkVFYZUWvQ3BT3rcuK383Jd64sqZmeFSKRRNu1s4QrFS
	 P+LVoVWWCl2G+b+AjtuJhAeFSpFyOj73T5vU2uKrdLZ1FTWZV8Lu35GOAW+hm/UccLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068457;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7qTu7JzYYiCFYtI5ZMLqBQG9zqUKCwsKvJP0KzyGnDI=;
	b=Cn95zfX1hiptzyhzuOXh08YzwW6gIbu57MpT2/+kG785mfWVpYVacp6UK8oC7o8NvcNc
	 OaRc7k3sYLK1LuJs6k+UPGsJnG5RP9ppgsBbNI4SgfkxRVYWTEDMt8EcD1NfcasNMUtwg
	 Bb8EQxo/+EyguCNhzIiUxr/lgdIoGEh7OcuKfX3mcjKwFpml7SpbHPrWhZ7vL503Bgw3q
	 UYoQeUyw3zklqNdLnD9PJPsBzbQmxSYCq8IQBb6uazPkfCgx6r7M/7+bEcAJHGTQC4TKH
	 Ru+UYQPWsJpENHS8gv9RHHF8gnUFRj9kZSufrlZ04SFAue+GKd/04I+jg6G5tPW5iHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f9cm/bzH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55C8606A339;
	Wed, 23 Dec 2026 23:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9cm/bzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB0F1F000DA;
	Wed, 23 Dec 2026 23:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068457;
	bh=7qTu7JzYYiCFYtI5ZMLqBQG9zqUKCwsKvJP0KzyGnDI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=f9cm/bzHAObhkryOzzbIGTf7oT1OOaxieOTeyRL4bzkDr5uHCLL+zWEHxv8b+CC0V
	 Orbd8vt9cQuWeCG0Ow9MW9Uf4znWZLUSat4mQgJSJBV0j0r7yJzXeVHzga9ThQUFWB
	 zTrNs4Nc8ssK7RMVpIWyhhAOptWn5kXsmVb7lliEMcwcZD0VtmHa5EkvPjW88D9pli
	 JgQ8kREvYYLl3R9CSBTQpJUzKe9jKrFXgzzznpxs0xRs1I9R30x0WONTTA7stty/4Q
	 K/p9JdjeIbAjxhS1RBlfhtG7lbdPZIDu2pE0gJLDaSLNHRbH/ItvIdY57DYyMnN2vA
	 Hb+a78M0RAwjg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAD93808236;
	Wed, 23 Dec 2026 23:27:37 +0000 (UTC)
Subject: Re: [GIT PULL] rpmsg updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261223162855.42851-1-andersson@kernel.org>
References: <20261223162855.42851-1-andersson@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261223162855.42851-1-andersson@kernel.org>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git rpmsg-v7.5
X-PR-Tracked-Commit-Id: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ad76644d3cad2f3a82ad83309a77020d96e71e14
Message-Id: <179806845611.2030591.9084745119298518706.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:36 +0000
To: Bjorn Andersson <andersson@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org, Brian Masney <bmasney@redhat.com>, Chrispine Tinega <dev@chrispinetinega.com>, Francesco Valla <francesco@valla.it>, Lianjie Wang <karin0.zst@gmail.com>, Lianjie Wang <lian@is.s.u-tokyo.ac.jp>, Yu Zhang <yuz08559@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 10:28:55 -0600:

> https://git.kernel.org/pub/scm/linux/kernel/git/remoteproc/linux.git rpmsg-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ad76644d3cad2f3a82ad83309a77020d96e71e14

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
