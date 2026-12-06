Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590585;
	b=mjqGTBY4Hq6pumB1A1Gtd1/tBJnpFJ6FotGjYFs1MgIb5ddtNRP3cEYtSceIa6KaGIEn
	 tifsgtKjFdKG3dyvoRDCK+GrgTNVDpBkUcXbeDSTU96c7Gos43UjCwBGYpa1zsT3cDMBe
	 TY51pGCv3U7LXOtYQ6XfMDG9dTs/aFxpd+qJGJAk4jH1aq3QcmkszDGQVw+h7Hln7JVJm
	 h8GdfI/Q/+2h7gucP0teoV0qRFtHZqe8s6QvXZ2tc55me6P8Llw02VIVUY1QUdVv+h5Uo
	 0QQn7vItVvhxn2GVav1eLa/K1T6X2S1a87Upsy7UnDJgs5QGVgICHr4DpJnZPO35GFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
	b=CGpTskOw3+8cDXYLtXofKXimkZarYFQBxxjUvPaES3Fbt/zeZxl6+xF8mEjzKorSFO7O
	 RQzerxzkdeSaV/C1lqqrh/J8wEjxsvHD4+SFtWgxJqqfBbQmA3r76bPvehAoYYLO77v4Z
	 w2Q0CpMUPsKuMBuFv/v/eXLa4xlpFvtl1WbEuMHbwkmTGfFfSB8cX8ukophYScKH7SP8I
	 4jbJNigiE5oobRrM0iGS/6cdLIboqoThICQJHf1CUUoTOsN+Kx9jK+fdH6Ni6Rudv9yS3
	 h2MDCdtnLX8gFv2pRXo+D1aRwvEu3Gvl60Ejniw2qSJ1Oquukgo71oF/mDBTrDeqPOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC3606A32F
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 20:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUBZvGFI
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so318512e87.3
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 12:56:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590583; cv=none;
        d=google.com; s=arc-20260327;
        b=ilTdeFPTMrSQkmF+QJvXX4opH+Ll/zNr4B4cf2M0aDLWlWA3vBthv9+10f/9TOzTkp
         JSM4HllloW4Xyq1D4nPoSdtcuYVI0pQOYM7ZRtZxYpcpUbsTJFZmHJQr+SNDnzvInT0+
         0HTmMe3TO10Y6bQ7q6WrkiygGzqA3KuYpGRHZSLfu6Dj7CpFDp5KQCOqDDb8V6G5r4Un
         jeAKlUKOEpUhgfcTqvdEcHaO8dA78aQ60rMLlopjwxdhMKoj/eEde18hpeuZctrWEOog
         1n/whcbruZxHK42x42KLyA8jGtNYOh5NBgM8Cp6zjXUPZnsRjcwkdVAlXlNzoGS7Hkg3
         8DYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        fh=o5lfm0fQFVB8BfJtvIH2QDY4NOzr7eydClbg1fjusF8=;
        b=HKzdTrt954nDPC0kUhOVbzJtghN7AlM/6pBA0mchequzaN5vQarLQXLCZdMUbbKpTr
         5uSrZB2Ullf1clZdAAqC3qS2k8m4UUhICDxQUIYjSpxbGgkR0q9NN9djwpnnZnfzfE4v
         CmbBBU5A1UBvCBK1DIwyspBalgaarbGEZT6ciw1vQYMNvOh5VMlp8J8QlL+kunBNk6Ov
         btI8q51JjBAKfeYEDcubVosvbI5M/7Yt6YiazBGY/NSFHTLIEJ19KMon2MjydBpgn8OL
         +EWzsflrAijaqfX5+zyel0+526vy5ejbXIp5A9utyDJZDcwUVhFpF1vmk/J42qoqitbh
         KbAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590583; x=1797195383; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=pUBZvGFIYlWF4hRljbwnTDYpn8c4m56+jsdBRfWeV6gxjaampeM9hvWHSpDkm1hWGd
         8vVh3LIp+lfnpyjRkbekALThtxo4jp2mxFoBd5AmXgWSM/bkccjVd7p7IGdxcnsLzsPD
         EYzUAxJLRwgKFj0l+ZUQQDlplWbPT0dRoV4bya/jX0hUfoVqNL35SDZOr6kG+84Z02cJ
         /fWjtFIzSvvrGybMohpZrepBN+g8NfErGZosWFBJK/EyxxrfHcLFz7AW71lvRWv4OIMJ
         n8mnvBZ1spuC29imi2Sd63KEJu6lkO/4RQiPpElau1GRB8/HpIGMGlWiMkJbgt8Uebu+
         LlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590583; x=1797195383;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8g7c/HlTmyE5TOA3eaZNNd4x5UXBDezhsU0Mia7+c0=;
        b=MRIyUnFtJGxeithM6gVlUAWH1rSiUc95VfEpUdMN58CEiIDdz9b8nYJLwna772C1QD
         x+X2U6NnOGSowrANXz2jv8HbSdKiELKFafgKbMlZgVNdutihkWa0/GVBZVdJ1bDTHv9a
         FL5Zw/156zFzeis2d0H7Rd+3Z93ELhUsyFp3GDMwzF9SeALQgOTWYEWuM83XAup+Z6n1
         8ZJZEkxRA+XJ8kbS0uYJxyWAR/gWTI7Mf82FmYEC95ntjUAxWAbSnOvUif6V1NB7dQxi
         n3ChUtDHE9ABbaslYudQUVPUNyHat2jqr+cBvrg94GCiKwdxeCiZnwA6hEJF9eO+uqLg
         /LLQ==
X-Forwarded-Encrypted: i=1; AL+hErHx+CnbP1G4qfHqvdbyjpxSrwaHUOeR1Qw5W1jZOhj4YO9PxmH6+O91jTFZ/Z7RDDSfd7NAw9o/BV1XlfLO37RD@vger.kernel.org
X-Gm-Message-State: AB4q+uGLNJF8UVgv7i0QfU5wTLNSecCkm/sxJwtykJQXQauw90IUOq2C
	Suq2lC7ijYS8DCnJAeV3n9LuG9Nx/gxooFf4ZgQp1CXRrtoxHI2KQWrGrVeY0Fa8K/rn6/PF/wJ
	TFHHmx1bTpWHtM+moCa18cI03KV/gxnI=
X-Gm-Gg: AZFdTZdL932rehNMN4Yc0KCi78HCdvw8Ffcvv+Sp6I8zjpR3q+863vKHcPlIWBj08W1
	u4qSSwsaKytxvIfWsO8j8PHjiJp42f9l0uU5nmfowuVXgpY8tqSfX4Dsk9gHwNE36P/rIFU+13l
	LqKrrpY1NB5mil5ujImck6uXAOtG/IZ02Oth5Z5bPsU8sIW+dNIbIX6hFQq3oL/hGaZVNoD0EFU
	AiMG2aB6CXBhV1XI2JzhBQtkKumiH7fD6013F3Kwn3bKrYN8KFuwokS41xif9StyEnqWrTCKpXj
	6K0HgnufffrMxZXFybRQbp+V0GN0f9z6pID3hqSTJ7tn7vB4lHetGhE+r1pyb0mnrU/hW4+i8kn
	WiV6slQSYpY1ekx5hqPkS80zTBfjH2JTfrnzk2cL2xIQwPlGGg61nKYDbZInpjdXsOiJZO1H5Ee
	G83o7F58C8hyTIS2pMTA==
X-Received: by 2002:a05:6512:4022:b0:5c3:3a8b:9de with SMTP id
 2adb3069b0e04-5c3861e8b25mr2105386e87.42.1796590583279; Sun, 06 Dec 2026
 12:56:23 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
In-Reply-To: <20261122-sc8180x-slpi-v1-0-345903fafc96@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:56:11 +0100
X-Gm-Features: Aa3M54pFpu62r1nnPfy1mj7QEe8FNp9IZaLhMmLDvOnoP8wq7XKTjd3FJ5ci-0E
Message-ID: <CAPcTEm-JOLK2HFg=+TJU6P4Av-GtJx-0c8cEgwbivOG0XOGVCw@mail.gmail.com>
Subject: Re: [PATCH 0/2] remoteproc: qcom: add SC8180X SLPI support
To: val@packett.cool
Cc: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this series. Val Packett had already posted the same SLPI
remoteproc and FastRPC support for SC8180X, and that version also has a
Tested-by on the SQ1:

https://lore.kernel.org/r/20261104080200.135431-1-val@packett.cool

I missed it before sending, sorry for the noise. For what it's worth,
the node layout in Val's v2 matches what my Surface Pro X SQ2 LTE runs,
where SLPI boots with qcslpi8180.mbn.

Thanks,
Robert
