Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567447;
	b=R1G76om9WL2ZO9wE6zQYDspWWPGOHcxtA2Wd0WDqOOvopeUa/OE9AjGElc++S3iazMbB
	 +e7g/uAktXkLzxN8Tlg+lvKDTOglSvQFAdbHxBUNzho+4+HfqD27dPzumThvxBQumXuNa
	 lkbgnOmJM/F0PaGvNy9ArTcxbsI3CGSAdWM8MD7ahyBZk/Pnx5WyiL1ZkjZ1zYFaRet3X
	 uozQcYrJZKlblrsbOoGhGtyBw/yilR7A3wRIiKwFsX1ngQUV9LX+UKwGkQ+N6Xre7tB54
	 X4WNlX2jNmx5u0AL0jOjlu3DNMAUS1qjW/NNOvTIodpJXKWcP8A/BMwqcJlfmSGOCKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567447;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DvqDbvixHgINwM0+oypr7ETn5BSEnUUNkrP1GEsA/ds=;
	b=xJa57IYKmcYHtI99cktWGZQsAA14tVvcZBDTCE7gWzRma8f4kRrE6U4+ScCKCZHvvV64
	 LPrpeLtJwy0Pht3obmwkSSfWtaQ1RH8+No5kmzh4MFRJ3SCPtQMk/eDj3kwZBpCMEWW3J
	 wG1VKIRBoScBEz6vLxFtECLkYfxkQp5Q0cp2mLg5umbX6mbGTUqPLil7I+fkt6tRefpmQ
	 zHcZgv/ZkUkl4xYNyDxvq9+gnKCSGCDysCYOkIaKJz3sRsQa6haIbSNIRJogBkpoXtJZP
	 y5rFFYkv19VPNSFeynupIZyWgtXo2E4xEOQzxuuD3vSzpuDYXXWvkspupijhWv15Wlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwyAlInt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE216606A31F;
	Tue, 29 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwyAlInt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798567447;
	b=iOYZ7ayKZuBwErQR0smSwVZokFy8JnNsQZTIk7PLzUvAfscZ1qHoZEs3DuzCTS+w5i6k
	 I/o1fPX67eLEBHqQWnehaUW1//RyGPjnCaau3y//dC1B1G+6Uepec2BO7xGGY9NwvhonC
	 J1yYMxVZfHmKb5tpT38cg/txduqjkfFo6lJ8xPInR3VZAv21VE69MhvGmcgaRqy6qEvhU
	 b3TakPbz8HBSEyz4K8yfr8aCPuYWBKMPU8MXpjavpOk4bKTzWSlYpbUaeeejNDK45XDVM
	 MXJn+vqutxtqDOnfYvOP9pF4nmJn0GLmE9YWCdSgXnnN0hCxeAOSd2heB0ZmZap+w0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567447;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DvqDbvixHgINwM0+oypr7ETn5BSEnUUNkrP1GEsA/ds=;
	b=LlslE7Om6KwC6a1E0u6D0POEbyCZbckMQRSzWH46f3O5aW5Bi3wC0FBR7lFVcDa5NboG
	 jstxbz0sRuv3XCVpItIlua0jyyZ2n7wLcVdb0IeVcmI1GM1Y1REaZAQ025GB94+jz+IkK
	 mNJpgs36MOHPbIJqpSHPD4swlKdbCrraVMpsHPxN2JNyXsPd9wj1JNQ2YTSOShTiRtcyq
	 h+OY2P4JXQ+NouCtXGq48PAGGDAgf+k9KgxlzWD5WKr3/Dg/oUy/Sjc9uC77fVMOs2X6Y
	 BGt5MC8woSQpuCNYsAr2TBGTE5tjz4KuHZXruiIi6Pigh3RKOiqGy64DG5I25eDTk+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 013BE1F000D9;
	Tue, 29 Dec 2026 18:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567447;
	bh=DvqDbvixHgINwM0+oypr7ETn5BSEnUUNkrP1GEsA/ds=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lwyAlIntY7WIWW2neHa2L+cPcExZq4OmVhYoJWWNy5s+zz/SaUavYj5ZwNbd7EDa6
	 rlJFUUZBQkllDv9exkEHe3/l5IG/Njqts3odKzOQoCD352rCDOYy80IVU7oH15b7ab
	 pa3d1ZfCdMaT7AkgsXQpLT13RAfWhmYp4D3OBsaNi+e4Jr80IPERClo3nXdqcKT0zF
	 1aFMlUzMYy7tbqtOWUvqjQSP0KxGzZpMMdKw4MWSZO7/Hj239a7Uexb8sUtqLjWsYd
	 QSUJkacfeS/jlijHvek2szhXtPbQrJJunDlJclT6sLkBA/5p2s/c/tfcJTIC0eaP5t
	 LV2bSq4H77+Ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55BC658840;
	Tue, 29 Dec 2026 18:04:06 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] remoteproc: qcom: pas: Hand the extra memory over
 at each start
Date: Tue, 29 Dec 2026 12:04:05 -0600
Message-Id: <20261229-pas-memory-each-start-v1-0-80d492c08c83@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABX2M2sC/yWMywrCMBAAf6Xs2QUbsA+vgh/Qq3hI0o1doQ920
 6KU/ruxPc7AzApKwqRwzVYQWlh5HBLkpwx8Z4cXIbeJwZxNkRtT42QVe+pH+SJZ36FGKxGrEFr
 nysJf6gCpnYQCf/bvA5r7DZ6H1Nm9ycf/EbbtBxr3kF9+AAAA
X-Change-ID: 20261229-pas-memory-each-start-8ffdbb76c59f
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567445; l=3113;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=92A6frrKJ5pOfGPBOHaNHI2E6KrarohVVGe86Sj1Yq4=;
 b=HlLWsfDh7q+dqdvyxv2lG/VTYEcVFwj7HkK47T6ZEA79/cOTzQjjhimerlQgSj7Ykw5T7lqVS
 LAqaRIIKJv5CpywMxf+nhk/maFfBb6oSOWNvmraMKvVJaja/O2a8WT7
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

On an SDX72 the second start of the modem in one boot reset the whole
system. The driver leaves the extra memory regions of the modem with it
when it stops; the vendor driver takes them back and hands them over
again. Patch 2 does the same, patch 1 only moves two functions.

This is an RFC, because the change was not tested alone, and not in this
form. All tests were on one device, an Inseego FX4200 (SDX72, of the SDX75
family), with 6.18.68 started from RAM by the vendor kernel and with
test-only changes, among them the IPA support for this SoC, which is not
upstream:

 - Without the change: the second start reset the whole system, in 2 of 2
   tries.
 - With this change and the one in the IPA driver named below: no reset in
   2 of 2 tries, but only one of them says something about it.
   In the first, qcom_scm_pas_init_image() for the modem returned -EINVAL
   at the second start, so the modem did not get to the point where the
   reset came before. The cause is not known.
   In the second, the second start worked: the modem registered, carried a
   small data session, ran for 60 s and stopped cleanly.

The other change is "net: ipa: Halt the channels of the modem when it
stops", sent to netdev as an RFC as well. Which of the two is needed is
not known, they were only tested together. The two do not depend on each
other to apply or to build.

The tested code is the same change made in 6.18. This version is compile
tested only, for arm64 with W=1.

Not tested: recovery from a crash, and the other modems with such regions.

Pending work on the same driver, as far as I found it on 2026-12-29:

 - "Don't mask shutdown error with SMEM lock bust" (v2) changes the lines
   next to the ones patch 2 adds in qcom_pas_stop(). Patch 2 keeps the
   result of the shutdown in a variable of its own, so it does not depend
   on that fix.
 - "Enable the SLPI IMU clock" adds functions at the place patch 1 moves
   its two to. That conflict is one of position only.
 - The series for the Nord ADSP clusters changes the start and the stop as
   well. It does not apply to the tree used here, so I did not try both.
 - "firmware: qcom: pas" (v4) does not touch this driver. "Unbind the
   remote processors across hibernation" (RFC) does, but on other lines.

Questions: is it right to do this for every processor with regions that
are not shared, or should it be limited to those it was seen on? And does
anyone know what the secure world expects here?

This work was written with Claude, an AI coding assistant, from the
analysis to the text.

---
Christopher Griffin (2):
      remoteproc: qcom: pas: Move the memory assignment functions up
      remoteproc: qcom: pas: Hand the extra memory over at each start

 drivers/remoteproc/qcom_q6v5_pas.c | 182 ++++++++++++++++++++++---------------
 1 file changed, 109 insertions(+), 73 deletions(-)
---
base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
change-id: 20261229-pas-memory-each-start-8ffdbb76c59f

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


