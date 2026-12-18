Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561532;
	b=NwszWXDAsHI3LdqVNHdgVwucQ7PQsegFeJ2h5I1mSHJ7/ejN/DnauK6lEVLV47AUfOLy
	 AMIZHDbpP3b0JKzVpiCuG/OGh9aGg5hyHl5muJIdnp36kd+cP9PTe0Gw79f5v1otUwuaF
	 gNB7I2DJID6ORHm0eDOTH+dI2FyB+BeLLdwNrg3rEu/tRkqqzip+N4/dx7C/gg5VY3LYv
	 Om/h2vw3UpbXYRbMBqyGZ92lHxzgSehig6JgVVGwS8D1W0Wqy0+dV4NBW59rlT/RbC5xn
	 eGWKpBYtUoJvg2FJev1oLU/qd1VWO+MJWLbyH8MIhtIFdrgA+lx8Gc3y8YSHDoyuJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
	b=iCPjb95siSiEP5lsEZ8f7bBxckNMC5JTgrMcEVucGXHZUIkMa/vL0//yVH7LPxsi0ywe
	 3UQtGFOIH5oLasG+nR3HmLQ2Ero3A7quvg1oRo/NhlS63c5wmjcwIH+ZlZrw+9T93NSVq
	 CjAX8xW3Xo0UB+Pbv0/2g7uJNi9oDB/t2sheO4qsl1/8L2gAUNWGlsstD3VHLTAi2cuCj
	 rvRC9FmbfqYR5MikqtaQepSrP27lmLcjTKMVNo15wLrBledwK9jco81iynw8hlgz4XKGa
	 sSA5AvUIrWZmUrP3Z2ahNJOvKMH5vSrhiBOHDRNCQl/vIzdxQ2M+/2uLKZdG9l9/J7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BQejy/DD";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A942606A680
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 02:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A942606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQejy/DD
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso832313a12.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 18:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561531; x=1798166331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=BQejy/DDXlACL+yKnGXaVCS9HBuaEYrUyUaq10+pscUJsYcXVKrJ/Q4kDAuczoDBku
         jexRLAbHbAyakj7PW1eaBnPISQ5/dRRc1A93myeBDiPMTUEXnic1wcJVEb0KxEwAq0T9
         YtuhMtO1wgrxqVYucg3KOrd4a9atZTPHPFsCRCAQc4rcwQu16tSMx4uwR2OXAIv9O2az
         uOvS7taEbGlVG8+/PtGaXlVwBfEvEkLQpIgUp1UUveiOYkNb12J91V4QYIHALwNVOeVU
         g6Y3JzIjLW0wvxGZYX8DC6nrq3VpNVLSQi2WAV3FDFp0ho+KHuUxyDb8xQrRtnd29pfZ
         ZVzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561531; x=1798166331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=pMGQqumJqzYwf6qbDDQhMqe8eCrVuoocAqX7WusR77Tc3/77OOHsjkjwRpLHiN7C0Q
         45GPoHQ4AR/7xJuKQv4rAEf9oLAOsHAyu3Ce50JMor1x7wP3dwopYZNKbyYd1DEI/m02
         hLQCVzZ12/+HNQLY2W0zVbV5RddFilD0iq65ar4OJFLbqdeDkbuvo603GG25B49pa8Ni
         6Fl4KPiZ/wegp37if5uor2fVf0YpJaXJTMRlJ2/pQmt1+BgYiqewmTeiFhCTPDtYfo4P
         Eo6TBjWhLdwqWwPxbQSd82k0PpaNrUyiyoanue8B8Dnr8FvHgspFa8eSnYwODmONaWoM
         wxlw==
X-Gm-Message-State: AB4q+uFh+gMpEuLbnEbZ7MGXak/yP1qnJV+gIACF4/JNQ11pQIsHLvuk
	JwKo1IJT/X3WVzpXWvfJ00TByIXsat16ohaNgLx+YdZLQMsF4hCr3w68
X-Gm-Gg: AZFdTZdmjdDPSZDZmw7Bzct4usDgiDnqqVtXym5MICUkni9pnzrIVW5bAJ9vAjfCRYE
	xrx6PPcwvFqhIgVizlg2fbP/wh8w7MFk8L1D3Do9kHP2TbamoVvFWb6o8buZpmxFsn+ZzJxs3Ob
	6Lu3t4jxHG83NAJ2rEBDkOOJE7baI+SU6dOifJkGOJlOImzyKobIyA+4mVkRbn7TH3OV0gRFplc
	s5LFKaMpe6JXEMr1A+d/u0LIePFg1WDXd7AqDLvsylTUTLZYZEvmcKji7yVVsEP0yFQ46sg+HPy
	CkFqD+wXAYZo7L2cXlAGWObc8A2DKIL8Q19q0hRQAHOLcxWEFqfRuySdCyL9pBzvrJi/nY4eLhS
	coypa3CUl6bZqCM+zIotaxHGRaNIg+f5q76huoiHM2JE+R1PhNycONJzO+MOBW4QnpqD4N4oGEh
	MMU0M9m9iFLh7xHLU3W+TFe/QronLKC8djmtVVdtrecXG49H/EMCqNBc6mzbVUzfZ9Ikrws8riA
	s/fON5v2buDaRAd7EeefPOy0N/GJfc/YdZz9rrkmJ3/QqpmzkP947gqg/mke9467a97GOVmpeYv
	+2LxnEJItZdZEkGBnk1YWdrHzMwDXeDKoCuJJYdzb4AxOvIv2Ki4iwM=
X-Received: by 2002:a05:6a21:e082:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-429e7fb4a07mr3851362637.29.1797561531311;
        Thu, 17 Dec 2026 18:38:51 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm1001495a12.8.2026.12.17.18.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:38:50 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: andersson@kernel.org,
	baolin.wang@linux.alibaba.com
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de,
	junan76@163.com,
	tglx@linutronix.de,
	linux-rt-devel@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH] hwspinlock: Convert the per-hwlock spinlock to raw_spinlock_t
Date: Fri, 18 Dec 2026 10:38:46 +0800
Message-Id: <20261218023846.2013939-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__hwspin_trylock() serializes every attempt on the hardware lock with
hwlock->lock in three of the four API modes (HWLOCK_IRQSTATE,
HWLOCK_IRQ and the default mode) and promises, on a successful return,
that "preemption (and possibly interrupts) is disabled" and the caller
"must not sleep".  The hold time matters: while the local CPU holds
the hwspinlock, a remote processor may be polling on the
interconnect.

On PREEMPT_RT, spinlock_t becomes an rtmutex-backed lock whose _irq
and _irqsave variants lose their interrupt handling:
spin_trylock_irq() and spin_trylock_irqsave() call plain
rt_spin_trylock() (the latter also clobbers *flags to zero),
spin_unlock_irq() and spin_unlock_irqrestore() never restore
interrupt state, and acquiring the lock disables migration but not
preemption.  All three purposes this lock is documented to serve are
therefore defeated: the critical section is no longer protected
against interrupts or preemption, so the hardware lock can be held
while its owner gets preempted for an unbounded time while the remote
side keeps polling, and the in_atomic/might_sleep detection the
comment above the switch promises no longer works either.

Convert hwlock->lock to raw_spinlock_t to restore the documented
behaviour on PREEMPT_RT.  The raw lock is only held across the single
hardware trylock attempt, never across the retry loop, and the
HWLOCK_RAW and HWLOCK_IN_ATOMIC modes never take it, so no
busy-wait critical section is introduced.  On non-PREEMPT_RT kernels
spinlock_t maps to raw_spinlock_t and nothing changes.

This conversion has been in use on PREEMPT_RT systems since early
2024.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/hwspinlock/hwspinlock_core.c     | 22 +++++++++++-----------
 drivers/hwspinlock/hwspinlock_internal.h |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hwspinlock/hwspinlock_core.c b/drivers/hwspinlock/hwspinlock_core.c
index a509b73da190d..39fe82ae535dc 100644
--- a/drivers/hwspinlock/hwspinlock_core.c
+++ b/drivers/hwspinlock/hwspinlock_core.c
@@ -97,7 +97,7 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 		return -EINVAL;
 
 	/*
-	 * This spin_lock{_irq, _irqsave} serves three purposes:
+	 * This raw_spin_lock{_irq, _irqsave} serves three purposes:
 	 *
 	 * 1. Disable preemption, in order to minimize the period of time
 	 *    in which the hwspinlock is taken. This is important in order
@@ -111,17 +111,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	 */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		ret = spin_trylock_irqsave(&hwlock->lock, *flags);
+		ret = raw_spin_trylock_irqsave(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		ret = spin_trylock_irq(&hwlock->lock);
+		ret = raw_spin_trylock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		ret = 1;
 		break;
 	default:
-		ret = spin_trylock(&hwlock->lock);
+		ret = raw_spin_trylock(&hwlock->lock);
 		break;
 	}
 
@@ -136,17 +136,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	if (!ret) {
 		switch (mode) {
 		case HWLOCK_IRQSTATE:
-			spin_unlock_irqrestore(&hwlock->lock, *flags);
+			raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 			break;
 		case HWLOCK_IRQ:
-			spin_unlock_irq(&hwlock->lock);
+			raw_spin_unlock_irq(&hwlock->lock);
 			break;
 		case HWLOCK_RAW:
 		case HWLOCK_IN_ATOMIC:
 			/* Nothing to do */
 			break;
 		default:
-			spin_unlock(&hwlock->lock);
+			raw_spin_unlock(&hwlock->lock);
 			break;
 		}
 
@@ -289,17 +289,17 @@ void __hwspin_unlock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	/* Undo the spin_trylock{_irq, _irqsave} called while locking */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		spin_unlock_irqrestore(&hwlock->lock, *flags);
+		raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		spin_unlock_irq(&hwlock->lock);
+		raw_spin_unlock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		/* Nothing to do */
 		break;
 	default:
-		spin_unlock(&hwlock->lock);
+		raw_spin_unlock(&hwlock->lock);
 		break;
 	}
 }
@@ -535,7 +535,7 @@ int hwspin_lock_register(struct hwspinlock_device *bank, struct device *dev,
 	for (i = 0; i < num_locks; i++) {
 		hwlock = &bank->lock[i];
 
-		spin_lock_init(&hwlock->lock);
+		raw_spin_lock_init(&hwlock->lock);
 		hwlock->bank = bank;
 
 		ret = hwspin_lock_register_single(hwlock, base_id + i);
diff --git a/drivers/hwspinlock/hwspinlock_internal.h b/drivers/hwspinlock/hwspinlock_internal.h
index f298fc0ee5adb..9fbd66e8a82f2 100644
--- a/drivers/hwspinlock/hwspinlock_internal.h
+++ b/drivers/hwspinlock/hwspinlock_internal.h
@@ -42,7 +42,7 @@ struct hwspinlock_ops {
  */
 struct hwspinlock {
 	struct hwspinlock_device *bank;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	void *priv;
 };
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

