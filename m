Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737075;
	b=Cue3IgwgwukxPaiTuU/3phVn0C8wwbrgezMDMvQW8in3Bja9cBbDCZNzIaeKpUvZXmSB
	 IL/elIpHsESArDd0uaCfaJlLteW/SHpfq5JEbvF2tQ14uIKfZ1OotC8FFgNnlW5NgITn8
	 rwG1GzROuO1s2Q3k81mxWCAogSt8Fj1/yUEl7ydkmsRP/LYKgCuaw2xMiaXWVOgJolLdz
	 jsE32j+QFEt0QHuwJthJE9o5fopjh1ghILU0dW42cAFfN3nnbnaXMG0OEkxGQ78aT439S
	 hiWCBbzZY5ResZENJhIAu7rhIflDQa/+9kcWg1H6FvhQwQPhSk4iUj+D426yDCMk1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LYQR4XEY1VlgocWB7c/0V3lfUyuppY7ybuaSX76MWYU=;
	b=PFplMe5bIjfHVmkRDpGCTv1fSXPEg0H0b3oEv2PlSKJliOMRHW4M2YAo5wmnvFU+xtBN
	 7iXXalkmIzg1hFxo4PXGgQNvt2zj8dx8K/YHe2mqvvGg4vCSF7eiLSI8KvGzecylkwQAY
	 MssP3QrhysbYtThZ1mIApaNm4xKJqQ9ETXtiaFoM/G8nImgZIGc5zYdNgg3rSK0ZmU31Q
	 uKOWXHeZy6q+PW2mPItATJVP8aklH6Zt3cjgTXSSzArV8Sj+5mYA6Uf7c22/8jZZ4ec/S
	 94c7x3aU+JOs7oqGPjEr7ihB1CQhif+SOvl3kMSrpksJDG7As7snnQeY7TUolB2uSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSl195uZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AA1606A31F;
	Thu, 31 Dec 2026 17:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSl195uZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35211F000CA;
	Thu, 31 Dec 2026 17:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737074;
	bh=LYQR4XEY1VlgocWB7c/0V3lfUyuppY7ybuaSX76MWYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BSl195uZx4G4IGtnfSNp1MPnbqgyH9XIbft0/iucbAZnfL/sBszq3ZI1OsosAgK42
	 H5wgkFprEg7R1lKZzaxKLmo/5DndfOl7w59tcBHeTDw316nlF1EWctQTRt8LKymqh0
	 PX5eNcy+MeL/IMsugndDsP+0wkoh4FjZEWhZcIJ94+/6J5g02dg1voJozOWYdncMHE
	 sjgwpKowRvH8asRKTSssBcVgvqC9IpxqMn7TuNyQXHybg3le3fCYUq+4PWRXRtTRIt
	 rdtBfdB171g9vc1PK+eEd+MIk1Ci5sS/a9RcHVC1nIlfe+JGi3xEosPD22LFpkCcMm
	 pjZXEMe49VQPw==
From: Danilo Krummrich <dakr@kernel.org>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	dakr@kernel.org,
	u.kleine-koenig@baylibre.com,
	arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
Date: Thu, 31 Dec 2026 18:11:10 +0100
Message-ID: <20261231171110.2525864-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225174039.3339366-1-luciano@lucianonery.dev>
References: <20261225174039.3339366-1-luciano@lucianonery.dev>
X-Patch-Reply: applied
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 17:40:39 +0000, Luciano Nery wrote:
> [PATCH] rpmsg: char: Allow binding through driver_override

Applied, thanks!

  Branch: driver-core-linus
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rpmsg: char: Allow binding through driver_override
      commit: 99a26631de1e

      [ Drop the notes on LLM assistance and QEMU testing from the commit
        message. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
