Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365432;
	b=S+749cBU30abbibTu7ujroMoxR7dF7Q6A20gRzlSrfm98gIh4t0wrY3uc4N3JwYmipyh
	 z770Cr6eX1O6zoxlWGECVYk8kFWvc354RI1Kuu6C3qGe5UrTgYpnSRqz43OEHs4EGACRU
	 vxcXx8LDQzJlR8rL4XcdKMOlkCS7XD/Zxm9kHy9jSWxCJLNxQ9hgwWerDTWi35Xf/RQ2q
	 TIsS430aZT6m1kwQAFdClEqdBjSVP+tKk1t1e2zR8PDaKFe721ztIXQshyJw8x2cm2efE
	 /5xiFBSp7m0FHmGM04+PMyXnez+ZO3yW7kZ0btDn2b589lYGiVHoG+rMfn9TQyPYO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7P1mD4utTHkg27w+PTvU8yYEnDbfMVd6tA6k8Ku2lzs=;
	b=fRZSIHg0ZKCHKT90uHAhpT4BnokueoE3eSXFZdxPm+QiK6aL6omKz3SefSz90CaTziMv
	 lDVarZxKBNNLZ+x9NoBR0FLZ0Z3/65o38/Q4u3LWI3WlhiXMezpUOG94QPVZ05ZcJpqQr
	 h2zV+tmLJdCSGVpIop6ktzydDs64ncQsGwm/RXE93d9sUTdsw3XCKe1pOK7naYQ/vVTtO
	 kvhk9k77IYH3EKxV4Ul4NLIQd7FfKeomCsuViN4TpM2EghWDKko9udC4sTlT1UHVWXAa0
	 /GZ/37QJIH82b82tiSQBWcpMOJ6+cLhg6rjgQ/9IpfGw7Ho57XLnnc8bXS9kbMjCWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqjvHIED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF1F606A31A;
	Sun, 27 Dec 2026 09:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqjvHIED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D151F000D9;
	Sun, 27 Dec 2026 09:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365432;
	bh=7P1mD4utTHkg27w+PTvU8yYEnDbfMVd6tA6k8Ku2lzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YqjvHIEDsYj23Qn1G/O2SWwVwiAe4pVH9kkh1UoH6BTG9nQ4ar3egYHh8J9ZMmzKN
	 9cgN2ugo6fW7mF2aQV82nmiojX0ffwMfB7Ewc0GPRad4uHvf11A1sE57npG5uw9Ruf
	 Kkd9m3nrCDVnbRd7CxYBf+AbdfJcb689XA1Yz9a16Oer936103LI/HM9G/I7MrgySF
	 81Cy3lwBqYKS4Pr5Cx/7aixbaguNmJ4eLcal4Cqpym4NwOOZzwpnLDi7il0k0J5qUp
	 3hHG0czKNHH/zP+YkLSDgP1uG7UdWklLmdXcCJNm5VMOLbGku46hTmyHfRVNHVcgBW
	 lk+FI7W87b+hA==
Message-ID: <sashiko-outbox-289514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the
 FIFO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Pinard" <olivierpinard92@gmail.com>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
References: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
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
Date: Sun, 27 Dec 2026 09:57:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rpmsg: qcom_smd: use kvmalloc() instead of kmalloc() for
  bounce_buffer
--

commit 51a43e6912bbc6dda4d22ea9b3aa56a531465b74
Author: Olivier Pinard <olivierpinard92@gmail.com>

rpmsg: qcom_smd: Make the bounce buffer as large as the FIFO

This commit removes the 4 KiB cap on the bounce buffer allocation in
qcom_smd_channel_open() and allocates channel->fifo_size bytes instead.

> diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
> index 7dbe1c6efe41d..78673fa267198 100644
> --- a/drivers/rpmsg/qcom_smd.c
> +++ b/drivers/rpmsg/qcom_smd.c
> @@ -816,14 +816,10 @@ static int qcom_smd_channel_open(struct qcom_smd_ch=
annel *channel,
>  				 rpmsg_rx_cb_t cb)
>  {
>  	struct qcom_smd_edge *edge =3D channel->edge;
> -	size_t bb_size;
>  	int ret;
> =20
> -	/*
> -	 * Packets are maximum 4k, but reduce if the fifo is smaller
> -	 */
> -	bb_size =3D min(channel->fifo_size, SZ_4K);
> -	channel->bounce_buffer =3D kmalloc(bb_size, GFP_KERNEL);
> +	/* A packet is only copied out once all of it is in the fifo */
> +	channel->bounce_buffer =3D kmalloc(channel->fifo_size, GFP_KERNEL);
>  	if (!channel->bounce_buffer)
>  		return -ENOMEM;

[Severity: Medium]
Should channel->bounce_buffer be allocated with kvmalloc() instead of
kmalloc()?

qcom_smd_create_channel() sets channel->fifo_size from SMEM with no upper
bound (commonly 8 to 128 KiB).  Because qcom_smd_channel_open() runs at
runtime via rpmsg_eptdev_open(), multi-page kmalloc() risks direct reclaim
stalls or -ENOMEM failures when memory is fragmented.

channel->bounce_buffer has no DMA or contiguity requirement, since
qcom_smd_channel_peek() uses CPU copies and ept->cb() already receives
ioremapped rx_fifo pointers.  Using kvmalloc() here and kvfree() in
qcom_smd_channel_close() falls back to vmalloc under fragmentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/43388c5c-6c23-428d-=
b14d-012fd629c5c6@gmail.com?part=3D1
