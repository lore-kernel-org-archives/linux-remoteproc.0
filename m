Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853222;
	b=FQo8ztiJrO6l9UidmsQQjfK35vr7AqENF8IB+23GksxxIHLp/9DHVO6m43R8rFDPrrca
	 V6b4RRPBF2rM/gr/g3vZAlPWeEM7hLm+sR3Btc/j/zdtSmX9cgUcoDL6wczHoaqeTu7iw
	 waVF/6fLZDIw2nvJPthCVkzuWPuQ19GRUYATA4joua8cxbi8sbdNmj7DblUZtBucvcRTW
	 W18Ge3mKlraaUD+C6FGpp1ROo5VI75z+j5zf8tt7mdJVDYuHabYzyjaBFPZC749NwrUH1
	 IOx5+hJhDZQ0cfMwO/wxn37cdJiuyX4orQ1EEAv/VuxCFfBoXrZ9aGoYy27e0Zca65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
	b=GDCGXb6w5PUmr5QJS7qooKifZiWAD+fLa006+W1KIJdxu6VwGPtTPCQeIje3fDvFFs2e
	 W4Ed2giEt2iRtbKnuDzOkZBtrHvvKPAYSD7AVPG0Borqu9hKTeqhJTHa1oO7APZX+ngUx
	 oAAGFxMCxpev52nWNxlrebLqOD8ABKScQ9xjnLdracIHIQPinNe9k+U8G+gek2vGts9OP
	 ac6UkD5We+uw2FL5b5XAEQpv2hkh92+KZWyfsjDUrmG8M7rGuSHVpOz1oylgvfMEPlrMj
	 kPX5l9LfoyMZbajEur223cyVkdaXjFq+z2/uIjvC1IwkaOVP+zujBKlOfblNtjUnbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6hR5zJA;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BAE606A68C
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 11:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BAE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6hR5zJA
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3bee35a6c17so13195461fa.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 03:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853220; x=1798458020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
        b=Y6hR5zJAXOWqoyu2CQMsL1gV7ce1Wc9hMFwo1y8rjy69hX6WeHN+RYG3BzpfID22lk
         6D2H5MGlHboYKpdmMCH87QXdG7uO+jISlQQFaVNS80wgz65NaNgFLnVmuWmQUuCSUaZl
         kuVHdmQx2iUDFT8U4c1XNF4B0krihz1KITI+6ZzXhv/7Y4B1vfHrCmnlOdB5diVYUyGQ
         dDklOz+EF0jkVs3ZMkSy1xEtJv+Z+L/Ud8Axal3L+kgmjs1iIR1qwgwA3a/YVn9QT6+C
         n7HMuJSlcOPDUQj44wCJixMv/yy036E/4vxNDZIo3KTT97jlp8ftjsJgyQnKB7pPTZWM
         v9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853220; x=1798458020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SsRWi4zwMgibAkjVNcBCbLBw7uSsiYwhwsqChMP7hng=;
        b=G8z+xZTKjKX+8cNvvHuwPvS2l7RJ6g+e6Lw1Thfbfs80Rmn2+cSmfWb0MFvV2AB/6h
         MuJx/KnsJS0DijRV9NTlS0GBRdpDSU8Ewe8Qt2QaNZ8DzcZkjWuwIFyL0NmgMtMJU3Uq
         K3Bo4zqS8RxxN5eWy3i/P6Dh25WBNvi8BbKBnv/kzTEY99i0hnWJAEmG+/Ju/qykgrvk
         RC7TVx48cIJE5ahDE9qdOtkobvtYJtOsmPOJvoxLreQQYWIh8szDGvv2Z5Zs4oj5ArRQ
         PSoQLAHho4gRrl5BjnGfHR9cPHCcO7nYQWolagrv7mnGBUxuEupbPRr5k5iOGBzzg1eW
         aLmg==
X-Forwarded-Encrypted: i=1; AL+hErGcFLYPYGbRRW9k1N28bdjPnNQz72wBhjunx1pgc/670jlFuXg3qTvGAF8eIkV9zEn1wAQWiAi21MV+EQ/ZODoI@vger.kernel.org
X-Gm-Message-State: AB4q+uEgQWx0ZfEyceh+5/LFMPP0vPBPp3jqz75mT3WlfFBIud0bCkrX
	/Q1qbZkMRxQrBtFaKQ/JRIsmBBXrSywIOwyx6UcKr+i/rW+QvMIYxu7RegBpknbSRlA=
X-Gm-Gg: AZFdTZcxA4vDXrTrQ+dC4bzUeuLSJQJo7nDZxW+FnCT6vdo8mlqi2h8OjDUC1lxWcqB
	2c03LjY2XOtEL+uKdNFRwJVM4gSkQMA3BZ/UkyunbCqr42PvT85+SVa8GqBKjGfmb4I7UNFuhBy
	Q5hxClpE9mYTn2wClM8t8TSZwL3XVtCEKVYbDMfLHr0Sq1KjidlYHtblhuyIu57N8HScZ4EyRbL
	j52gcmip7k0LZ94UoBiNYFg3BQSUJ4q8iAbZ0JnIsGwoBrPSiR2y8SAul7EB+sSd95JFGF+YbET
	HmvOGHux3hghVFDTTald342a9qBViiDNzK96p051FiBYuumauq43jQQStSZU8kRqSxzU0Vw/HQo
	2pykdW/3Psa95m5LH5LJGHDFABeg+AIsu3XRVYp3JLPbKsbxbEACoivKfcNbAO/hj7/xuo4TP48
	H1lylFo8qocPufn1AAffCFU/0dReZP2iMZ5VURG3NVycl5fy68As7p2iMJzg/mUIP9hDsYrEcA2
	jCMcVtvfuEmPbn4rH8mAjq1vgXBXmAbnjhy0NVI9EHnCRnsICyt5V/pKCsg5ft9kPBHnLnqGn6c
	9Z60oQBOIqc/aOfYBdLCkWrgq2f3IKhSzs6EPxdLmwtnDEdKB8FLutCm3gCDNarZW9l7mdSNucQ
	nUBXxr2xuljcTEdSkRsJzDd7FlXMG1oRPiLHGRRIEZ/xRczKNTPnn3fDcPgL2igFB4Y/6bYfggm
	9/DJniGKkS2lgzddqdGEH5c7fR23gLXq3Sd0e9UvfPgBoADBwp4EOe
X-Received: by 2002:a05:651c:1a08:b0:3c0:d19e:a130 with SMTP id 38308e7fff4ca-3c0d19ea4d0mr4474951fa.8.1797853220195;
        Mon, 21 Dec 2026 03:40:20 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3bc55sm18102001fa.32.2026.12.21.03.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:40:19 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Mon, 21 Dec 2026 13:40:15 +0200
Message-ID: <20261221114015.3366912-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayQT2j9nFUc50mJv@linaro.org>
References: <20261217144223.1402454-1-gabin278@gmail.com> <ayQT2j9nFUc50mJv@linaro.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Stephan,

On Thu, Dec 17, 2026, Stephan Gerhold wrote:
> Do we need to move the ept->ops assignment at all? AFAICT
> qcom_glink_rx_data() doesn't use it, so keeping the assignment where it
> was should address Sashiko's first two concerns.

Right, it is not needed there. v3 sets ops where it was before, after
the open has succeeded, and on a failed open it clears only the
callback, its device and its private data:

https://lore.kernel.org/r/20261221113959.3366424-1-gabin278@gmail.com/

About the other two: the drivers that use drvdata without a check
could already get a callback before probe (the patch only makes that
time longer by the open-ack round trip), and rpmsg_wwan_ctrl gets its
own small fix in the wwan core.
