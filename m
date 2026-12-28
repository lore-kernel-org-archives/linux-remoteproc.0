Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468526;
	b=175Xvf74Ml3ZjcZHtQv3edxS/AQKFKsB5MwqQIrVYPLoeq+iPABNXgoH4St52QfQ7yz9
	 r/e1My3unKV/njdEHRZ7rayVjM/Ymqv4N90p64ghY/B/zHLdI2ZkilTHD1kbyTj4F7EWM
	 OncqUpFmrDAeUWUY3Sqq5yHIyqni8k3r0cXmqxsaBjqcUEzkyCrUFOrbEeUFLZb7jUaPp
	 VDUXEdjmKv4EHVlE2kLPP6+NpjErsgBwKwISCpJMZNFWhOc7KqandWYq+hRiFHuAS/Y/3
	 HVy+3dWyPccE55PQPOCzvP+Ug6Yn41dr//Qzzr6AxBhEJ60ob8wnmR7EaAYVx1gGilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XN0T/9NjTpL/qhq9NG9PoWCshfRY42hWAkOLtjJ7Bck=;
	b=Hz9GF26vzTxhWrmmzvVMD4cwi+nXY2jLZliBB/EgLkb18EBXaVFXpkXR1Rgx92AB9KKr
	 QnYnzR6unMfPtNGNJ62B/+hbUhjvgSfrAMXqYJO5+TxfmHrj5x8gkVjvJu7ucT1hgCVjv
	 6EHCPlKp27eRbtCtKNJUn5E3xNQn4rgqmaVR+suZFZXf8Em9yId7WkPkp+Fy+QGJvn3X3
	 b2/1q8kmqBI7xAgmsKbNJVJNMgd3bgMDqlGX1nLkmRz1qisil6kn6Mwd+F+EfkuLIn1Ww
	 ptlDQye+p6UNT13cbLjA7s/enNWZSBMU8MHOT6YjMetkezzoVjqZupNBsn2VXgThktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbECXFo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD2A606A68B;
	Mon, 28 Dec 2026 14:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbECXFo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71F261F000DB;
	Mon, 28 Dec 2026 14:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468525;
	bh=XN0T/9NjTpL/qhq9NG9PoWCshfRY42hWAkOLtjJ7Bck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YbECXFo4EsAR/h8UrgMzok+W/2mWJTEmz9jeF4f428TxOIEcOMweCOogCMTnSGwoi
	 8R11TbwVVRiXST+YlWYUwZvzRLyRCBcYv4NscFGwEWwPAmbDSUV4zB6oTifbB2m0fM
	 iegxGCMGkE1g6kE8k+BcZn8j1Q6mdLzhF5mpdTWmZC9emfo9ZsudBrRYDnU3J3aKiB
	 wZmcmkx1C4r849JUHKqbGreMuxeJ6WVCPJt4nB2/mLV3RjYU97wOAn3Mrk7THONqTH
	 5cAND6wbvOQiSC10icWKF8ZHJ+zrsHswkTTYxeVYsP3GntglmLtVAlR/lakM4/Dxr8
	 mSl1B9dsXnUNg==
Message-ID: <sashiko-outbox-290538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] rpmsg: qcom_smd: Set fTAIL in our half of the
 channel info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <arapaille@atlr-engineering.com>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228-smd-rx-fixes-send-v1-2-fe09cb9bc14d@atlr-engineering.com>
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <20261228-smd-rx-fixes-send-v1-2-fe09cb9bc14d@atlr-engineering.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:35:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rpmsg: qcom_smd: per-packet wmb() in qcom_smd_channel_advance()
  adds IRQ cost
--

commit 7bd76e4e513b3be397a26ca014757153da5c797a
Author: Alexandre Rapaille <arapaille@atlr-engineering.com>

rpmsg: qcom_smd: Set fTAIL in our half of the channel info

This commit moves setting fTAIL to the local TX channel info when
advancing the RX tail, clears the remote's fTAIL in the interrupt
handler, and stops clearing the local fTAIL in __qcom_smd_send().

> diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
> index 1ff6be2b34e31..e86a15e7a51c5 100644
> --- a/drivers/rpmsg/qcom_smd.c
> +++ b/drivers/rpmsg/qcom_smd.c
> @@ -534,6 +534,10 @@ static void qcom_smd_channel_advance(struct qcom_smd=
_channel *channel,
>  	tail +=3D count;
>  	tail &=3D (channel->fifo_size - 1);
>  	SET_RX_CHANNEL_INFO(channel, tail, tail);
> +
> +	/* The remote must see the new tail once it sees fTAIL */
> +	wmb();
> +	SET_TX_CHANNEL_FLAG(channel, fTAIL, 1);
>  }

[Severity: Low]
Does putting wmb() and SET_TX_CHANNEL_FLAG(channel, fTAIL, 1) inside
qcom_smd_channel_advance() add unnecessary hardirq overhead?

qcom_smd_channel_intr() runs in hardirq context from qcom_smd_edge_intr()
under edge->channels_lock and channel->recv_lock.  Its drain loop calls
qcom_smd_channel_advance() twice per received packet: once for the header
and once via qcom_smd_channel_recv_single() for the payload.

During RX bursts, this executes two system-wide write barriers per packet
instead of a single update per interrupt, increasing hardirq latency.
Setting fTAIL after the header alone is also redundant when the payload is
consumed on the next iteration.

Tracking whether tail was advanced in the loop and issuing wmb() and
SET_TX_CHANNEL_FLAG(channel, fTAIL, 1) once after the loop would preserve
the ordering with a single barrier per interrupt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-smd-rx-fix=
es-send-v1-0-fe09cb9bc14d@atlr-engineering.com?part=3D2
